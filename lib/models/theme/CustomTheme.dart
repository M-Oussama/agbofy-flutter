
import 'ThemeItem.dart';

/// primary : {"text":null,"surface":null}
/// secondary : {"text":null,"surface":null}
/// ternary : {"text":null,"surface":null}
/// error : {"text":null,"surface":null}

class CustomTheme {
  CustomTheme({
    ThemeItem? primary,
    ThemeItem? secondary,
    ThemeItem? ternary,
    ThemeItem? error,}){
    _primary = primary;
    _secondary = secondary;
    _ternary = ternary;
    _error = error;
  }

  CustomTheme.fromJson(dynamic json) {
    _primary = json['primary'] != null ? ThemeItem.fromJson(json['primary']) : null;
    _secondary = json['secondary'] != null ? ThemeItem.fromJson(json['secondary']) : null;
    _ternary = json['ternary'] != null ? ThemeItem.fromJson(json['ternary']) : null;
    _error = json['error'] != null ? ThemeItem.fromJson(json['error']) : null;
  }
  ThemeItem? _primary;
  ThemeItem? _secondary;
  ThemeItem? _ternary;
  ThemeItem? _error;
  CustomTheme copyWith({  ThemeItem? primary,
    ThemeItem? secondary,
    ThemeItem? ternary,
    ThemeItem? error,
  }) => CustomTheme(  primary: primary ?? _primary,
    secondary: secondary ?? _secondary,
    ternary: ternary ?? _ternary,
    error: error ?? _error,
  );
  ThemeItem? get primary => _primary;
  ThemeItem? get secondary => _secondary;
  ThemeItem? get ternary => _ternary;
  ThemeItem? get error => _error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_primary != null) {
      map['primary'] = _primary?.toJson();
    }
    if (_secondary != null) {
      map['secondary'] = _secondary?.toJson();
    }
    if (_ternary != null) {
      map['ternary'] = _ternary?.toJson();
    }
    if (_error != null) {
      map['error'] = _error?.toJson();
    }
    return map;
  }

}