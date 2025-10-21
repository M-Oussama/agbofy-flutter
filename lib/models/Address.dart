
import 'Position.dart';

/// createdAt : "2024-01-11T09:22:39.445Z"
/// deleted : false
/// deletedAt : null
/// id : "2d75545b-4adf-42b6-bab4-c3cfa9625e6b"
/// isActive : true
/// lastUpdated : null
/// name : null
/// telephone : []
/// localityId : null
/// address : null
/// building : null
/// entry : null
/// appartement : null
/// position : {"time":null,"alt":null,"lat":null,"lng":null}
/// locality : null

class Address {
  Address({
    String? createdAt,
    bool? deleted,
    dynamic deletedAt,
    String? id,
    bool? isActive,
    dynamic lastUpdated,
    dynamic name,
    List<dynamic>? telephone,
    dynamic localityId,
    dynamic address,
    dynamic cityName,
    dynamic building,
    dynamic entry,
    dynamic appartement,
    Position? position,
    dynamic locality,}){
    _createdAt = createdAt;
    _deleted = deleted;
    _deletedAt = deletedAt;
    _id = id;
    _isActive = isActive;
    _lastUpdated = lastUpdated;
    _name = name;
    _telephone = telephone;
    _localityId = localityId;
    _address = address;
    _cityName = cityName;
    _building = building;
    _entry = entry;
    _appartement = appartement;
    _position = position;
    _locality = locality;
  }

  Address.fromJson(dynamic json) {
    _createdAt = json['createdAt'];
    _deleted = json['deleted'];
    _deletedAt = json['deletedAt'];
    _id = json['id'];
    _isActive = json['isActive'];
    _lastUpdated = json['lastUpdated'];
    _name = json['name'];
    if (json['telephone'] != null) {
      _telephone = [];
      json['telephone'].forEach((v) {
        _telephone?.add(v);
      });
    }
    _localityId = json['localityId'];
    _address = json['address'];
    _cityName = json['cityName'];
    _building = json['building'];
    _entry = json['entry'];
    _appartement = json['appartement'];
    _position = json['position'] != null ? Position.fromJson(json['position']) : null;
    _locality = json['locality'];
  }
  String? _createdAt;
  bool? _deleted;
  dynamic _deletedAt;
  String? _id;
  bool? _isActive;
  dynamic _lastUpdated;
  dynamic _name;
  List<dynamic>? _telephone;
  dynamic _localityId;
  dynamic _address;
  dynamic _cityName;
  dynamic _building;
  dynamic _entry;
  dynamic _appartement;
  Position? _position;
  dynamic _locality;
  Address copyWith({  String? createdAt,
    bool? deleted,
    dynamic deletedAt,
    String? id,
    bool? isActive,
    dynamic lastUpdated,
    dynamic name,
    List<dynamic>? telephone,
    dynamic localityId,
    dynamic address,
    dynamic cityName,
    dynamic building,
    dynamic entry,
    dynamic appartement,
    Position? position,
    dynamic locality,
  }) => Address(  createdAt: createdAt ?? _createdAt,
    deleted: deleted ?? _deleted,
    deletedAt: deletedAt ?? _deletedAt,
    id: id ?? _id,
    isActive: isActive ?? _isActive,
    lastUpdated: lastUpdated ?? _lastUpdated,
    name: name ?? _name,
    telephone: telephone ?? _telephone,
    localityId: localityId ?? _localityId,
    address: address ?? _address,
    cityName: cityName ?? _cityName,
    building: building ?? _building,
    entry: entry ?? _entry,
    appartement: appartement ?? _appartement,
    position: position ?? _position,
    locality: locality ?? _locality,
  );
  String? get createdAt => _createdAt;
  bool? get deleted => _deleted;
  dynamic get deletedAt => _deletedAt;
  String? get id => _id;
  bool? get isActive => _isActive;
  dynamic get lastUpdated => _lastUpdated;
  dynamic get name => _name;
  List<dynamic>? get telephone => _telephone;
  dynamic get localityId => _localityId;
  dynamic get address => _address;
  dynamic get cityName => _cityName;
  dynamic get building => _building;
  dynamic get entry => _entry;
  dynamic get appartement => _appartement;
  Position? get position => _position;
  dynamic get locality => _locality;
  String getAdressName() => _address?["fr"] ?? "";
  String getCityName() => _cityName?["fr"] ?? "";

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['createdAt'] = _createdAt;
    map['deleted'] = _deleted;
    map['deletedAt'] = _deletedAt;
    map['id'] = _id;
    map['isActive'] = _isActive;
    map['lastUpdated'] = _lastUpdated;
    map['name'] = _name;
    if (_telephone != null) {
      map['telephone'] = _telephone?.map((v) => v).toList();
    }
    map['localityId'] = _localityId;
    map['address'] = _address;
    map['cityName'] = _cityName;
    map['building'] = _building;
    map['entry'] = _entry;
    map['appartement'] = _appartement;
    if (_position != null) {
      map['position'] = _position?.toJson();
    }
    map['locality'] = _locality;
    return map;
  }

}