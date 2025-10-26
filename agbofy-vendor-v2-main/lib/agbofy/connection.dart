part of 'agbofy.dart';

Parse? _parseApp;
bool _userInit = false;
Map<String, dynamic> configApp = {};

T _parseObject<T extends ParseObject>(String collection) {
  return _Base.getClass<T>(collection);
}

class _MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

// ignore: avoid_classes_with_only_static_members
class _ParseConnection {
  static late final SharedPreferences prefs;
  static ParseUser? _user;
  static List<Map<String, dynamic>> _userRoles = [];
  static late ParseCloudFunction _payFunction;
  static final StreamController<ParseUser?> _userStream =
      StreamController.broadcast(sync: true);
  static final LiveQuery _liveQuery = LiveQuery();
  static Subscription? _subscription;
  static void get _unSubscribe {
    if (_subscription != null) {
      _liveQuery.client.unSubscribe(_subscription!);
      _subscription = null;
    }
    _cleanSavedInformations;
  }

  static Future<void> initUserService(
      [ParseOptions? options, FutureOr<void> Function()? initFn]) async {
    HttpOverrides.global = _MyHttpOverrides();
    prefs = await SharedPreferences.getInstance();

    DefaultParseOptions._currentPlatform = options;

    try {
      _parseApp = await DefaultParseOptions.currentPlatform.initParse(
        coreStore: await CoreStoreSembast.getInstance(
          password: DefaultParseOptions.currentPlatform.appId,
        ).catchError((err) => CoreStoreSembast.getInstance()),
        // debug: true, // When enabled, prints logs to console
        // autoSendSessionId: true, // Required for authentication and ACL
      ).timeout(const Duration(seconds: 8));
    } catch (e) {
      print('Erreur lors de l\'initialisation Parse: $e');
      rethrow;
    }

    // Ajout d'un timeout et gestion d'erreur pour éviter le blocage de l'application
    try {
      var response = await ParseConfig(debug: true).getConfigs()
        .timeout(const Duration(seconds: 5), onTimeout: () {
          print('Timeout lors de la récupération des configurations');
          // Créer une réponse d'erreur sans utiliser le constructeur avec success
          var response = ParseResponse();
          response.error = ParseError(message: 'Timeout');
          return response;
        });

      if (response.result is Map<String, dynamic>) {
        configApp.addAll(response.result as Map<String, dynamic>);
      }
    } catch (e) {
      print('Erreur lors de la récupération des configurations: $e');
      // Continuer l'exécution même en cas d'erreur
    }
    await initFn?.call();
    _payFunction = ParseCloudFunction('pay');
    _userStream.stream.listen((user) {
      _user = user;
    });
    ParseUser? user;
    try {
      user = await _ParseConnection.signInSilently
          .catchError((e) => null); // initial user event;
    } catch (e) {
      var cUser = ((await ParseUser.currentUser()) as ParseUser?);
      if (cUser != null) {
        Agbofy._onLogoutUser?.call(_ParseConnection.currentUser);
        cUser.logout();
      }
    } finally {}
    _userInit = true;
    var c = Completer();
    late StreamSubscription<ParseUser?> e;
    e = _userStream.stream.listen(
      (event) {
        e.cancel();
        c.complete();
      },
    );
    _ParseConnection.isLogged.listen((event) {});
    // Future.delayed(Duration(milliseconds: 500), () {
    _userStream.add(user);
    thread(() {
      _userStream.add(user);

      thread(() {
        _userStream.add(user);
      });
    });
    // });

    return c.future;
  }

  static Future<void> _initUser(ParseUser user) async {
    var needSave = false;
    ({
      'photoURL': "",
      'phoneNumber': '',
      'displayName': "",
      'type': 0,
      'active': true,
      'suscription': 0, // Date
    }).forEach((key, value) {
      if (user.get(key) == null) {
        needSave = true;
        user.set(key, value);
      }
    });
    if (needSave) await user.save(); //
    if (!(user.emailVerified ?? false)) user.verificationEmailRequest();
  }

  static _setUserLiveQuery(ParseUser user) async {
    if (_user == null) {
      if (user!.get('active') == false) {
        throw AuthException('user-is-disabled', message: 'User is disabled');
      }
      final query = QueryBuilder<ParseObject>(_parseObject('_User'))
        ..whereEqualTo('objectId', user.objectId);
      _unSubscribe;
      _subscription = await _liveQuery.client.subscribe(query);
      _subscription!.on(LiveQueryEvent.delete, (value) async {
        await signout;
      });
      _subscription!.on(LiveQueryEvent.update, (value) async {
        await _user?.getUpdatedUser();
        if ((_user?.get('active') ?? false) == false) {
          await signout;
        } else {
          _userStream.add(_user); // force update user
        }
      });
      var currentUserFromServer =
          await ParseUser.getCurrentUserFromServer(user.sessionToken!);
      var getMyRoles = ParseCloudFunction("getMyRoles");
      var roles = await getMyRoles.execute();
      if (roles.result is List) {
        _userRoles = (roles.result as List)
            .map((e) =>
                e is Map ? (e.map((key, value) => MapEntry("$key", value))) : e)
            .whereType<Map<String, dynamic>>()
            .toList();
      } else {
        _userRoles = [];
      }
    }
    _userStream.add(user);
  }

  static ParseUser get user {
    return _user!;
  }

  static ParseUser get currentUser {
    return user;
  }

  static Stream<bool> get isLogged {
    StreamController<bool> c = StreamController.broadcast(sync: true);
    _userStream.stream.asBroadcastStream().listen(
      (data) {
        var isLogged = data != null;
        c.add(isLogged);
      },
    );
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      c.sink.add(_user != null);
    });
    return c.stream;
  }

  static Future<void> get _cleanSavedInformations async {
    // get user info
    await Future.wait([
      prefs.remove('@pwd'),
      // prefs.remove('@user'),
    ]);
  }

  static Future<ParseResponse?> loginWithLocalAuth({
    String? password,
    String? username,
  }) async {
    if (username != null && password == null) {
      throw AuthException("username-is-null",
          message: "If username is set, password can't be null!");
    }
    if (username == null && password != null) {
      throw AuthException("password-is-null",
          message: "If password is set, username can't be null!");
    }

    // Trigger the authentication flow
    // get user info
    var username0 = (username ?? prefs.getString('@user'))?.trim();
    var password0 = password == null
        ? prefs.getString('@pwd')
        : _crypt("$username0~$password");
    // Obtain the auth details from the request
    if (username0 != null && password0 != null) {
      // Create a new credential

      await Future.wait([
        prefs.setString('@user', username0),
        prefs.setString('@pwd', password0),
      ]);
      ParseUser u = ParseUser(username0, password0, null);
      // ParseUser u = ParseUser(_username, _password, null);
      final res = await u.login();
      if (res.error == null) {
        u.fetch();
        u.sessionToken;
        await ParseUser.currentUser();
        if(u.get("domain") != null && u.get("domain").objectId == Agbofy._currentDomain.objectId){
          return res;
        }else{
          // remove logged user
          await u.logout(deleteLocalUserData: true);
          throw AuthException("412 INVALID_DOMAIN",
            message: "Utilisateur not found");
        }
      }
      throw AuthException("${res.error!.code} ${res.error!.type}",
          message: res.error!.message);
    }
    return null;
  }

  static Future<String?> changeUserPwd(String oldPwd, String newPwd) async {
    if (_user != null) {
      var ret = await verifyUserPwd(oldPwd);
      if (ret != null) return ret;
      return ParseCloudFunction("changePwd").execute(
          parameters: <String, dynamic>{
            keyVarEmail: _user!.emailAddress,
            keyVarPassword: _crypt(oldPwd)
          }).then((res) => res.result);
    }
    return null;
  }

  static Future<String?> verifyUserPwd(String pwd) async {
    if (_user != null) {
      return ParseCloudFunction("checkPwd")
          .execute(parameters: {keyVarPassword: pwd}).then((res) => res.result);
    }
    return null;
  }

  static Future<String?> resetUserPwd(String email) async {
    if (_user != null) {
      return ParseCloudFunction("resetPwd")
          .execute(parameters: {keyVarEmail: email}).then((res) => res.result);
    }
    return null;
  }

  static Future<ParseUser?> registerLocalAuth(
      {
        required String username,
      required String password,
      String? email,
      Map<String, dynamic> extra = const {},
      bool signinUser = false}) async {
    var pwd = _crypt("$username~$password");
    var user = ParseUser.createUser(username.trim(), pwd, email?.trim());
    user.set('domain', Agbofy.currentDomain!);
    extra.forEach((key, value) {
      user.set(key, value);
    });
    user.save();
    await Future.wait([
      prefs.setString('@user', username),
      prefs.setString('@pwd', pwd),
    ]);
    if (signinUser) {
      await user.signUp(allowWithoutEmail: true);
      return signInSilently;
    }
    return null;
  }

  static Future<ParseUser?> signinWith({
    String? password, String? username,
  }) =>
      _signin(username: username, password: password);
  static Future<ParseUser?> get signInSilently => _signin(silent: true);
  static Future<ParseUser?> _signin(
      {String? password, String? username, bool silent = false}) {
    final c = Completer<ParseUser?>();
    thread(() async {
      ParseUser? user = await ParseUser.currentUser();
      if (Agbofy._onLoginUser != null && user != null) {
        user = await Agbofy._onLoginUser!(user);
      }
      if (user != null) {
        await _setUserLiveQuery(user);
        return c.complete(user);
      }

      try {
        await loginWithLocalAuth(username: username, password: password);
        user = await ParseUser.currentUser();
        if (Agbofy._onLoginUser != null && user != null) {
          user = await Agbofy._onLoginUser!(user);
        }
        if (user != null) {
          await _initUser(user);
          if (user.get('active') == false) {
            return c.completeError(
                AuthException('user-is-disabled', message: 'User is disabled'));
          } else {
            await _setUserLiveQuery(user);
            return c.complete(user);
          }
        } else {
          return c.complete(null);
          // c.completeError(
          //     AuthException('user-is-null', message: 'User is null'));
        }
      } on AuthException catch (e) {
        // print('AuthException ...  ${e.message}');
        c.completeError(e);
      } catch (e) {
        return c.completeError(AuthException("error", message: "$e"));
        // if (e.code == 'user-not-found') {
        //   print('No user found for that email.');
        // } else if (e.code == 'wrong-password') {
        //   print('Wrong password provided for that user.');
        // }
      } finally {}
    });
    return c.future;
  }

  static Future<void> get signout => Future.delayed(Duration.zero, () async {
        if (_user == null) return;
        _unSubscribe;
        Agbofy._onLogoutUser?.call(_ParseConnection.currentUser);
        await _user?.deleteLocalUserData();
        await _user!.logout(deleteLocalUserData: true);
        _userStream.add(null); // notify logout
        return;
      });

  static QueryBuilder<ParseObject> collection(String collection) {
    final query = QueryBuilder<ParseObject>(_parseObject(collection));
    return query;
  }

  static Future<ParseObject?> doc(String collection,
      {String? objectId,
      QueryBuilder<ParseObject> Function(QueryBuilder<ParseObject> query)?
          where,
      List<String> orderBy = const []}) async {
    var query = _ParseConnection.collection(collection);
    if (objectId != null && objectId.isNotEmpty) {
      query.whereEqualTo('objectId', objectId);
    }
    if (where != null) {
      query = where(query);
    }

    for (var element in orderBy) {
      if (element.startsWith(RegExp(r"(DESC\s+|\+)")) ||
          !element.startsWith(RegExp(r"(ASC\s+|-)"))) {
        query.orderByDescending(
            element.replaceFirst(RegExp(r"^(DESC\s+|\+)"), ""));
      } else {
        query
            .orderByAscending(element.replaceFirst(RegExp(r"^(ASC\s+|-)"), ""));
      }
    }
    return (query..setLimit(1)).first();
  }

  static _Futures get futures => _Futures();
  static _Streams get streams => _Streams();
}

class _Futures {
  _Futures();

  Future<List<T>> collection<T extends ParseObject>(String collection,
      {QueryBuilder<T> Function(QueryBuilder<T> query)?
          where,
      List<String> orderBy = const []}) {
    var query = QueryBuilder<T>(_parseObject<T>(collection));
    if (where != null) {
      query = where(query);
    }

    for (var element in orderBy) {
      if (element.startsWith(RegExp(r"(DESC\s+|\+)")) ||
          !element.startsWith(RegExp(r"(ASC\s+|-)"))) {
        query.orderByDescending(
            element.replaceFirst(RegExp(r"^(DESC\s+|\+)"), ""));
      } else {
        query
            .orderByAscending(element.replaceFirst(RegExp(r"^(ASC\s+|-)"), ""));
      }
    }
    return query.find();
  }

  Future<T?> doc<T extends ParseObject>(
    String collection,
    {
      String? objectId,
      QueryBuilder<T> Function(QueryBuilder<T> query)?
          where,
    }
  ) {
    QueryBuilder<T> query = QueryBuilder<T>(_parseObject<T>(collection));
    if(objectId != null){
      query.whereEqualTo('objectId', objectId);
    }
    if (where != null) {
      query = where(query);
    }
    

    return (query..setLimit(1)).first();
  }
}

class AgbofyStream<T>{
  final StreamController<T> _streamController;

  AgbofyStream(StreamController<T> streamController) : _streamController = streamController;
  
  StreamSubscription<T> listen(void Function(T event)? onData, {Function? onError, void Function()? onDone, bool? cancelOnError}) {
     return _streamController.stream.listen(onData, onDone: onDone, onError: onError,cancelOnError: cancelOnError);
  }

  AgbofyStream<S> transform<S>(StreamTransformer<T, S> streamTransformer) {
    StreamController<S> controller = StreamController.broadcast();
    streamTransformer.bind(_streamController.stream).pipe(controller);
    return AgbofyStream(controller);
  }
  close(){
    _streamController.close();
  }
  Stream<T> get stream => _streamController.stream.asBroadcastStream();
}
class _Streams {
  AgbofyStream<List<T>> collection<T extends ParseObject>(String collection,
      {QueryBuilder<T> Function(QueryBuilder<T> query)?
          where,
      List<String> orderBy = const []}) {
    Subscription<T>? subscription;
    late StreamController<List<T>> controller;
    controller = StreamController<List<T>>.broadcast(
      onListen: () async {
        initStream([bool registerLoggedStream = true]) async {
          if (subscription != null) return;
          final streamsObjects = <T>[];
          var query = QueryBuilder<T>(_parseObject<T>(collection));
          if (where != null) {
            query = where(query);
          }      
          for (var element in orderBy) {
            if (element.startsWith(RegExp(r"(DESC\s+|\+)")) ||
                !element.startsWith(RegExp(r"(ASC\s+|-)"))) {
              query.orderByDescending(
                  element.replaceFirst(RegExp(r"^(DESC\s+|\+)"), ""));
            } else {
              query.orderByAscending(
                  element.replaceFirst(RegExp(r"^(ASC\s+|-)"), ""));
            }
          }
          subscription =
              await _ParseConnection._liveQuery.client.subscribe<T>(query);
            
          for (var element in LiveQueryEvent.values) {
            subscription!.on(element, (value) async {
            });
          }
          void delete(value) async {
            final index =
                streamsObjects.indexWhere((v) => v.objectId == value.objectId);
            if (index != -1) {
              streamsObjects.removeAt(index);
              controller.add(streamsObjects);
            }
          }

          void enter(T value) async {
            final index =
                streamsObjects.indexWhere((v) => v.objectId == value.objectId);
            if (index != -1) {
              streamsObjects[index] = value;
            } else {
              streamsObjects.add(value);
            }
            controller.add(streamsObjects);
          }

          subscription!.on(LiveQueryEvent.delete, delete);
          subscription!.on(LiveQueryEvent.leave, delete);
          subscription!.on(LiveQueryEvent.update, enter);
          subscription!.on(LiveQueryEvent.enter, enter);
          subscription!.on(LiveQueryEvent.create, (T value) async {
            streamsObjects.add(value);
            controller.add(streamsObjects);
          });
          subscription!.on(LiveQueryEvent.error, (error) async {
            controller.addError(error);
          });
          if (registerLoggedStream) {
            _ParseConnection.isLogged.asBroadcastStream().listen((event) {
              _ParseConnection._liveQuery.client.unSubscribe(subscription!);
              subscription = null;
              initStream(false);
            });
          }
          // controller.add(streamsObjects);

          SchedulerBinding.instance.addPostFrameCallback((timeStamp) async {
            try {
                  var res = await query.find();
                  streamsObjects.clear(); // remove all document
                  streamsObjects.addAll(res); // inser all new doc
                  controller.add(streamsObjects); // dispatch new documents
                } catch (e) {
                  controller.addError(e);
                }
          },);
        }

        initStream();
      },
      onCancel: () {
        if (subscription != null) {
          _ParseConnection._liveQuery.client.unSubscribe<T>(subscription!);
        }
      },
    );
    return  AgbofyStream(controller);
  }

  AgbofyStream<T?> doc<T extends ParseObject>(String collection,
      {String? objectId,
      QueryBuilder<T> Function(QueryBuilder<T> query)?
          where}) {
    return this.collection<T>(collection, where: (query) {
      query = where?.call(query) ?? query;
      if(objectId!= null){
        query.whereEqualTo("objectId", objectId);
      }
      query.setLimit(1);
      return query;
    }).transform(StreamTransformer.fromHandlers(
      handleData: (data, sink) {
        sink.add(data.elementAtOrNull(0));
      },
    ));
  }
}

class AuthException implements Exception {
  // ignore: public_member_api_docs
  @protected
  AuthException(
    this.code, {
    this.message,
    this.email,
    this.credential,
    this.phoneNumber,
    this.tenantId,
  }) : super();

  /// The email of the user's account used for sign-in/linking.
  final String? message;
  final String code;
  final String? email;

  /// The [AuthCredential] that can be used to resolve the error.
  final dynamic credential;

  /// The phone number of the user's account used for sign-in/linking.
  final String? phoneNumber;

  /// The tenant ID being used for sign-in/linking.
  final String? tenantId;
}

String _crypt(String pwd) {
  // return pwd;
  // print("PWD $pwd");
  //
  // var bytes = utf8.encode("${DefaultParseOptions.currentPlatform.appId}~$pwd"); // data being hashed

  // var digest = sha1.convert(bytes);
  // print("PWD $digest");
  // return digest.toString();
  var key = utf8.encode(DefaultParseOptions.currentPlatform.appId);
  var bytes = utf8.encode(pwd);

  var hmacSha256 = Hmac(sha256, key); // HMAC-SHA256


  return hmacSha256.convert(bytes).toString();
}

Map<Key, Timer> _threadTTL = {};
Future<T> thread<T>(FutureOr<T> Function() action,
    {Key? key, Duration waitDuration = const Duration(milliseconds: 100)}) {
  if (key != null && _threadTTL[key] != null && _threadTTL[key]!.isActive) {
    _threadTTL[key]!.cancel();
  }
  Completer<T> completer = Completer();
  var t = Timer(key != null ? waitDuration : Duration.zero, () async {
    completer.complete(await Future.microtask(() {
      return action();
    }));
  });
  if (key != null) {
    _threadTTL[key] = t;
  }
  return completer.future;
}
