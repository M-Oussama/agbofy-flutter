part of 'agbofy.dart';

String _serverUrl = const String.fromEnvironment("SERVER");
final ParseOptions _server = ParseOptions(
  appId:const String.fromEnvironment("APP_NAME", defaultValue: "agbofy"),
  // Options:
  // 1. Local: "http://10.0.2.2:1337" (nécessite MongoDB)
  // 2. Back4App: "https://parseapi.back4app.com" (gratuit, en ligne)
  // 3. Production: "https://loo.re"
  serverUrl: domainHost(_serverUrl.isEmpty ? "https://parseapi.back4app.com": _serverUrl),
  liveQuery: true,
  clientKey: const String.fromEnvironment("CLIENT_KEY", defaultValue: "00b111c110f546e0a9884d106bb23f3f")
);

/// Default [ParseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'parse_options.dart';
/// // ...
/// await DefaultParseOptions.currentPlatform.initParse(
///   options: DefaultParseOptions.currentPlatform,
/// );
/// ```
class DefaultParseOptions {
  static ParseOptions?  _currentPlatform;
  static ParseOptions get currentPlatform {
    if(_currentPlatform != null) {
      return _currentPlatform!;
    }
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultParseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultParseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultParseOptions are not supported for this platform.',
        );
    }
  }

  static ParseOptions get web => _server;

  static ParseOptions get android => _server;

  static ParseOptions get ios => _server;

  static ParseOptions get macos => _server;
}

class ParseOptions {
  const ParseOptions({
    required this.appId,
    required this.serverUrl,
    this.api = '/parse',
    this.appName,
    this.appVersion,
    this.appPackageName,
    this.locale,
    this.liveQuery,
    this.clientKey,
    this.masterKey,
    this.sessionId,
    this.registeredSubClassMap,
    this.liveListRetryIntervals,
    this.fileDirectory,
  });

  final String appId;
  final String serverUrl;
  final String api;
  final String? appName;
  final String? appVersion;
  final String? appPackageName;
  final String? locale;
  final bool? liveQuery;
  final String? clientKey;
  final String? masterKey;
  final String? sessionId;
  final String? fileDirectory;
  final Map<String, sdk.ParseObjectConstructor>? registeredSubClassMap;
  final List<int>? liveListRetryIntervals;
  Future<Parse> initParse({
    sdk.CoreStore? coreStore,
    SecurityContext? securityContext,
    sdk.ParseUserConstructor? parseUserConstructor,
    sdk.ParseFileConstructor? parseFileConstructor,
    sdk.ParseConnectivityProvider? connectivityProvider,
    Stream<void>? appResumedStream,
    sdk.ParseClientCreator? clientCreator,
    bool debug = false,
    bool autoSendSessionId = true,
  }) async {
    return Parse().initialize(
      appId,
      '$serverUrl/${api.replaceAll(RegExp(r'^/+'), '')}',
      liveQueryUrl: (liveQuery ?? true)
          ? serverUrl
              .replaceFirst(RegExp(r'^https:'), r'wss:')
              .replaceFirst(RegExp(r'^http:'), r'ws:')
          : null,
      coreStore: coreStore,
      debug: debug,
      autoSendSessionId: autoSendSessionId,
      securityContext: securityContext,
      parseUserConstructor: parseUserConstructor,
      parseFileConstructor: parseFileConstructor,
      connectivityProvider: connectivityProvider,
      appResumedStream: appResumedStream,
      clientCreator: clientCreator,
      appName: appName,
      appVersion: appVersion,
      appPackageName: appPackageName,
      locale: locale,
      clientKey: clientKey,
      masterKey: masterKey,
      sessionId: sessionId,
      fileDirectory: fileDirectory,
      registeredSubClassMap: {
        ..._registredClass,
        ...(registeredSubClassMap??{})
      },
      liveListRetryIntervals: liveListRetryIntervals,
    );
  }
}
