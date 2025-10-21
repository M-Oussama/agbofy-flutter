

/// text : null
/// surface : null

class ThemeItem {
  ThemeItem({
    dynamic text,
    dynamic surface,}){
    _text = text;
    _surface = surface;
  }

  ThemeItem.fromJson(dynamic json) {
    _text = json['text'];
    _surface = json['surface'];
  }
  dynamic _text;
  dynamic _surface;
  ThemeItem copyWith({  dynamic text,
    dynamic surface,
  }) => ThemeItem(  text: text ?? _text,
    surface: surface ?? _surface,
  );
  dynamic get text => _text;
  dynamic get surface => _surface;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['text'] = _text;
    map['surface'] = _surface;
    return map;
  }

}
