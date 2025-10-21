import 'Address.dart';
import 'theme/CustomTheme.dart';
import 'theme/Splash.dart';

/// createdAt : "2024-01-11T09:22:39.456Z"
/// deleted : false
/// deletedAt : null
/// id : "3b8dcbc5-058b-445f-b72d-c38788c0249a"
/// isActive : true
/// lastUpdated : null
/// customerId : "84a7ff2f-684b-40fe-a495-f40d6dcf565c"
/// image : null
/// favicon : null
/// localDomain : "boutique-oliver"
/// domain : null
/// splash : {"image":null,"text":null,"surface":null,"copyRight":{"fr":null}}
/// name : {"fr":"Boutique Oliver"}
/// description : {"fr":null}
/// maintenance : null
/// active : null
/// delivery : null
/// addressId : "2d75545b-4adf-42b6-bab4-c3cfa9625e6b"
/// currency : null
/// subscriptionIds : null
/// abuseIds : null
/// language : null
/// lightTheme : {"primary":{"text":null,"surface":null},"secondary":{"text":null,"surface":null},"ternary":{"text":null,"surface":null},"error":{"text":null,"surface":null}}
/// darkTheme : {"primary":{"text":null,"surface":null},"secondary":{"text":null,"surface":null},"ternary":{"text":null,"surface":null},"error":{"text":null,"surface":null}}
/// storeLinks : null
/// socialLinks : null
/// level : null
/// otherSalePlatform : null
/// category : null
/// usageType : null
/// address : {"createdAt":"2024-01-11T09:22:39.445Z","deleted":false,"deletedAt":null,"id":"2d75545b-4adf-42b6-bab4-c3cfa9625e6b","isActive":true,"lastUpdated":null,"name":null,"telephone":[],"localityId":null,"address":null,"building":null,"entry":null,"appartement":null,"position":{"time":null,"alt":null,"lat":null,"lng":null},"locality":null}
/// subscriptions : null
/// noteAndComments : null
/// abuses : null

class Shop {
  Shop({
    String? createdAt,
    bool? deleted,
    dynamic deletedAt,
    String? id,
    bool? isActive,
    dynamic lastUpdated,
    String? customerId,
    dynamic image,
    dynamic favicon,
    String? localDomain,
    dynamic domain,
    Splash? splash,
    Map<String, dynamic>? name,
    Map<String, dynamic>? description,
    dynamic maintenance,
    dynamic active,
    dynamic delivery,
    String? addressId,
    dynamic currency,
    dynamic subscriptionIds,
    dynamic abuseIds,
    dynamic language,
    CustomTheme? lightTheme,
    CustomTheme? darkTheme,
    dynamic storeLinks,
    dynamic socialLinks,
    dynamic level,
    dynamic otherSalePlatform,
    dynamic category,
    dynamic usageType,
    Address? address,
    dynamic subscriptions,
    dynamic noteAndComments,
    dynamic abuses,
  }) {
    _createdAt = createdAt;
    _deleted = deleted;
    _deletedAt = deletedAt;
    _id = id;
    _isActive = isActive;
    _lastUpdated = lastUpdated;
    _customerId = customerId;
    _image = image;
    _favicon = favicon;
    _localDomain = localDomain;
    _domain = domain;
    _splash = splash;
    _name = name;
    _description = description;
    _maintenance = maintenance;
    _active = active;
    _delivery = delivery;
    _addressId = addressId;
    _currency = currency;
    _subscriptionIds = subscriptionIds;
    _abuseIds = abuseIds;
    _language = language;
    _lightTheme = lightTheme;
    _darkTheme = darkTheme;
    _storeLinks = storeLinks;
    _socialLinks = socialLinks;
    _level = level;
    _otherSalePlatform = otherSalePlatform;
    _category = category;
    _usageType = usageType;
    _address = address;
    _subscriptions = subscriptions;
    _noteAndComments = noteAndComments;
    _abuses = abuses;
  }

  Shop.fromJson(dynamic json) {
    _createdAt = json['createdAt'];
    _deleted = json['deleted'];
    _deletedAt = json['deletedAt'];
    _id = json['id'];
    _isActive = json['isActive'];
    _lastUpdated = json['lastUpdated'];
    _customerId = json['customerId'];
    _image = json['image'];
    _favicon = json['favicon'];
    _localDomain = json['localDomain'];
    _domain = json['domain'];
    _splash = json['splash'] != null ? Splash.fromJson(json['splash']) : null;
    _name = json['name'] != null ?  json['name'] : null;
    _description = json['description'] != null
        ?  json['description']
        : null;
    _maintenance = json['maintenance'];
    _active = json['active'];
    _delivery = json['delivery'];
    _addressId = json['addressId'];
    _currency = json['currency'];
    _subscriptionIds = json['subscriptionIds'];
    _abuseIds = json['abuseIds'];
    _language = json['language'];
    _lightTheme = json['lightTheme'] != null
        ? CustomTheme.fromJson(json['lightTheme'])
        : null;
    _darkTheme = json['darkTheme'] != null
        ? CustomTheme.fromJson(json['darkTheme'])
        : null;
    _storeLinks = json['storeLinks'];
    _socialLinks = json['socialLinks'];
    _level = json['level'];
    _otherSalePlatform = json['otherSalePlatform'];
    _category = json['category'];
    _usageType = json['usageType'];
    _address =
        json['address'] != null ? Address.fromJson(json['address']) : null;
    _subscriptions = json['subscriptions'];
    _noteAndComments = json['noteAndComments'];
    _abuses = json['abuses'];
  }

  String? _createdAt;
  bool? _deleted;
  dynamic _deletedAt;
  String? _id;
  bool? _isActive;
  dynamic _lastUpdated;
  String? _customerId;
  dynamic _image;
  dynamic _favicon;
  String? _localDomain;
  dynamic _domain;
  Splash? _splash;
  Map<String, dynamic?>? _name;
  Map<String, dynamic?>? _description;
  dynamic _maintenance;
  dynamic _active;
  dynamic _delivery;
  String? _addressId;
  dynamic _currency;
  dynamic _subscriptionIds;
  dynamic _abuseIds;
  dynamic _language;
  CustomTheme? _lightTheme;
  CustomTheme? _darkTheme;
  dynamic _storeLinks;
  dynamic _socialLinks;
  dynamic _level;
  dynamic _otherSalePlatform;
  dynamic _category;
  dynamic _usageType;
  Address? _address;
  dynamic _subscriptions;
  dynamic _noteAndComments;
  dynamic _abuses;

  Shop copyWith({
    String? createdAt,
    bool? deleted,
    dynamic deletedAt,
    String? id,
    bool? isActive,
    dynamic lastUpdated,
    String? customerId,
    dynamic image,
    dynamic favicon,
    String? localDomain,
    dynamic domain,
    Splash? splash,
    Map<String, dynamic>? name,
    Map<String, dynamic>? description,
    dynamic maintenance,
    dynamic active,
    dynamic delivery,
    String? addressId,
    dynamic currency,
    dynamic subscriptionIds,
    dynamic abuseIds,
    dynamic language,
    CustomTheme? lightTheme,
    CustomTheme? darkTheme,
    dynamic storeLinks,
    dynamic socialLinks,
    dynamic level,
    dynamic otherSalePlatform,
    dynamic category,
    dynamic usageType,
    Address? address,
    dynamic subscriptions,
    dynamic noteAndComments,
    dynamic abuses,
  }) =>
      Shop(
        createdAt: createdAt ?? _createdAt,
        deleted: deleted ?? _deleted,
        deletedAt: deletedAt ?? _deletedAt,
        id: id ?? _id,
        isActive: isActive ?? _isActive,
        lastUpdated: lastUpdated ?? _lastUpdated,
        customerId: customerId ?? _customerId,
        image: image ?? _image,
        favicon: favicon ?? _favicon,
        localDomain: localDomain ?? _localDomain,
        domain: domain ?? _domain,
        splash: splash ?? _splash,
        name: name ?? _name,
        description: description ?? _description,
        maintenance: maintenance ?? _maintenance,
        active: active ?? _active,
        delivery: delivery ?? _delivery,
        addressId: addressId ?? _addressId,
        currency: currency ?? _currency,
        subscriptionIds: subscriptionIds ?? _subscriptionIds,
        abuseIds: abuseIds ?? _abuseIds,
        language: language ?? _language,
        lightTheme: lightTheme ?? _lightTheme,
        darkTheme: darkTheme ?? _darkTheme,
        storeLinks: storeLinks ?? _storeLinks,
        socialLinks: socialLinks ?? _socialLinks,
        level: level ?? _level,
        otherSalePlatform: otherSalePlatform ?? _otherSalePlatform,
        category: category ?? _category,
        usageType: usageType ?? _usageType,
        address: address ?? _address,
        subscriptions: subscriptions ?? _subscriptions,
        noteAndComments: noteAndComments ?? _noteAndComments,
        abuses: abuses ?? _abuses,
      );

  String? get createdAt => _createdAt;

  bool? get deleted => _deleted;

  dynamic get deletedAt => _deletedAt;

  String? get id => _id;

  bool? get isActive => _isActive;

  dynamic get lastUpdated => _lastUpdated;

  String? get customerId => _customerId;

  dynamic get image => _image;

  dynamic get favicon => _favicon;

  String? get localDomain => _localDomain;

  dynamic get domain => _domain;

  Splash? get splash => _splash;

  Map<String, dynamic>? get name => _name;

  Map<String, dynamic>? get description => _description;

  dynamic get maintenance => _maintenance;

  dynamic get active => _active;

  dynamic get delivery => _delivery;

  String? get addressId => _addressId;

  dynamic get currency => _currency;

  dynamic get subscriptionIds => _subscriptionIds;

  dynamic get abuseIds => _abuseIds;

  dynamic get language => _language;

  CustomTheme? get lightTheme => _lightTheme;

  CustomTheme? get darkTheme => _darkTheme;

  dynamic get storeLinks => _storeLinks;

  dynamic get socialLinks => _socialLinks;

  dynamic get level => _level;

  dynamic get otherSalePlatform => _otherSalePlatform;

  dynamic get category => _category;

  dynamic get usageType => _usageType;

  Address? get address => _address;

  dynamic get subscriptions => _subscriptions;

  dynamic get noteAndComments => _noteAndComments;

  dynamic get abuses => _abuses;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['createdAt'] = _createdAt;
    map['deleted'] = _deleted;
    map['deletedAt'] = _deletedAt;
    map['id'] = _id;
    map['isActive'] = _isActive;
    map['lastUpdated'] = _lastUpdated;
    map['customerId'] = _customerId;
    map['image'] = _image;
    map['favicon'] = _favicon;
    map['localDomain'] = _localDomain;
    map['domain'] = _domain;
    if (_splash != null) {
      map['splash'] = _splash?.toJson();
    }
    if (_name != null) {
      map['name'] = _name;
    }
    if (_description != null) {
      map['description'] = _description;
    }
    map['maintenance'] = _maintenance;
    map['active'] = _active;
    map['delivery'] = _delivery;
    map['addressId'] = _addressId;
    map['currency'] = _currency;
    map['subscriptionIds'] = _subscriptionIds;
    map['abuseIds'] = _abuseIds;
    map['language'] = _language;
    if (_lightTheme != null) {
      map['lightTheme'] = _lightTheme?.toJson();
    }
    if (_darkTheme != null) {
      map['darkTheme'] = _darkTheme?.toJson();
    }
    map['storeLinks'] = _storeLinks;
    map['socialLinks'] = _socialLinks;
    map['level'] = _level;
    map['otherSalePlatform'] = _otherSalePlatform;
    map['category'] = _category;
    map['usageType'] = _usageType;
    if (_address != null) {
      map['address'] = _address?.toJson();
    }
    map['subscriptions'] = _subscriptions;
    map['noteAndComments'] = _noteAndComments;
    map['abuses'] = _abuses;
    return map;
  }
}


