import 'package:flutter/foundation.dart';

import '../core/RestApiResponseCodes.dart';

class DataResponse<T> {
  T? data;
  List<T>? datas;
  int? statusCode;
  String? statusMessage;

  DataResponse({
    this.data,
    this.datas,
    this.statusMessage,
    this.statusCode,
  });

  factory DataResponse.fromJson(Map<String, dynamic> json) {
    return DataResponse(
      statusMessage: json["statusMessage"],
      statusCode: json["statusCode"],
      data: json.containsKey("data") ? dataFromJson(json['data'], T) : null,
      datas: json['data'] != null && json['data'] is List
          ? (json['data'] as List).map<T>((e) => dataFromJson(e, T)).toList()
          : null,
    );
  }

  static DataResponse<dynamic> withError(dynamic error) {
    return DataResponse(statusCode: 400, statusMessage: "", data: error);
  }

  static DataResponse<T> withTypedError<T>(dynamic error) {
    return DataResponse(statusCode: 400, statusMessage: "", data: error);
  }

  static dataFromJson(json, Type t) {
    if (kDebugMode) {
      print(t.toString());
    }
    // if (t.toString() == "User") {
    //   return User.fromMap(json);
    // }

    return json;
  }

  bool get hasError => statusCode != MOBILE_SUCCESS_OPERATION;
}
