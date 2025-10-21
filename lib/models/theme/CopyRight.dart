
/// fr : null

class CopyRight {
  CopyRight({
    dynamic fr,
  }) {
    _fr = fr;
  }

  CopyRight.fromJson(dynamic json) {
    _fr = json['fr'];
  }

  dynamic _fr;

  CopyRight copyWith({
    dynamic fr,
  }) =>
      CopyRight(
        fr: fr ?? _fr,
      );

  dynamic get fr => _fr;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['fr'] = _fr;
    return map;
  }
}