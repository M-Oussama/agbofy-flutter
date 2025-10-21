
/// time : null
/// alt : null
/// lat : null
/// lng : null

class Position {
  Position({
    dynamic time,
    dynamic alt,
    dynamic lat,
    dynamic lng,}){
    _time = time;
    _alt = alt;
    _lat = lat;
    _lng = lng;
  }

  Position.fromJson(dynamic json) {
    _time = json['time'];
    _alt = json['alt'];
    _lat = json['lat'];
    _lng = json['lng'];
  }
  dynamic _time;
  dynamic _alt;
  dynamic _lat;
  dynamic _lng;
  Position copyWith({  dynamic time,
    dynamic alt,
    dynamic lat,
    dynamic lng,
  }) => Position(  time: time ?? _time,
    alt: alt ?? _alt,
    lat: lat ?? _lat,
    lng: lng ?? _lng,
  );
  dynamic get time => _time;
  dynamic get alt => _alt;
  dynamic get lat => _lat;
  dynamic get lng => _lng;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['time'] = _time;
    map['alt'] = _alt;
    map['lat'] = _lat;
    map['lng'] = _lng;
    return map;
  }

}