
import 'CopyRight.dart';

/// image : null
/// text : null
/// surface : null
/// copyRight : {"fr":null}

class Splash {
  Splash({
    dynamic image,
    dynamic text,
    dynamic surface,
    CopyRight? copyRight,
  }) {
    _image = image;
    _text = text;
    _surface = surface;
    _copyRight = copyRight;
  }

  Splash.fromJson(dynamic json) {
    _image = json['image'];
    _text = json['text'];
    _surface = json['surface'];
    _copyRight = json['copyRight'] != null
        ? CopyRight.fromJson(json['copyRight'])
        : null;
  }

  dynamic _image;
  dynamic _text;
  dynamic _surface;
  CopyRight? _copyRight;

  Splash copyWith({
    dynamic image,
    dynamic text,
    dynamic surface,
    CopyRight? copyRight,
  }) =>
      Splash(
        image: image ?? _image,
        text: text ?? _text,
        surface: surface ?? _surface,
        copyRight: copyRight ?? _copyRight,
      );

  dynamic get image => _image;

  dynamic get text => _text;

  dynamic get surface => _surface;

  CopyRight? get copyRight => _copyRight;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['image'] = _image;
    map['text'] = _text;
    map['surface'] = _surface;
    if (_copyRight != null) {
      map['copyRight'] = _copyRight?.toJson();
    }
    return map;
  }
}
