import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../constants.dart';
import '../../models/DataResponse.dart';
import '../AppInit.dart';
import '../NavigationService.dart';
import '../locator.dart';

class ApiProvider {
  final Dio dio = Dio();
  String token = "";

  ApiProvider({String? jwt, bool? withoutAuth}) {
    NavigationService _navigationService = locator<NavigationService>();
    jwt = jwt ?? _navigationService.appRepository.token;

    if (jwt != null) {
      token = jwt;
    } else {
      var tokenPrefString = AppInit.hiveSettingBox
          .get("$storageKey$storageTokenSuffix", defaultValue: null); 
      // var language = translate.currentLanguage;
      if (tokenPrefString != null) {
        token = tokenPrefString;
      }
    }
    if (kDebugMode) {
      print("-----tokenPrefString-----");
      print(token);

      dio.interceptors.add(LogInterceptor(
        responseBody: true,
        responseHeader: true,
        requestHeader: true,
        request: true,
        requestBody: true,
      ));
    }
    dio.interceptors
        .add(InterceptorsWrapper(onRequest: (RequestOptions options, handler) {
      if (withoutAuth == null || withoutAuth == false)
        options.headers["Authorization"] = "Bearer $token";
      handler.next(options);
    }, onError: (DioException error, ErrorInterceptorHandler handler) async {
      if (error.response != null && error.response?.statusCode == 401 ||
          error.response?.statusCode == 403) {
        /*
              disconnect USER here
             */
        _navigationService.logOut();
        //return dio.request(options.path, options: options);
      } else {
        handler.next(error);
      }
    }));
  }

  Future<DataResponse<dynamic>> login(dynamic data) async {
    try {
      Response response =
          await dio.post("$BASE_URL/mobile/client/account/login", data: data);
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getShopConfig(String domainName) async {
    try {
      Response response =
          await dio.post("$BASE_URL/commons/retrieve-config", data: {
        "subDomain": domainName,
        "domaine": null,
      });
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getShopInfos() async {
    try {
      Response response = await dio.get("$BASE_URL/mobile/shop/infos");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getCategories() async {
    try {
      Response response =
          await dio.get("$BASE_URL/mobile/client/shop-category/find");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getArticles({String? filter, String? categoryId}) async {
    try {
      Response response = await dio.get(
          "$BASE_URL/mobile/client/shop-article/find?filter=${filter ?? ""}&categoryId=${categoryId ?? ""}");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> sendCheckoutData(payload) async {
    try {
      print(payload);
      Response response = await dio
          .post("$BASE_URL/mobile/client/shop-order/new", data: payload);
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> sendRegistrationData(payload) async {
    try {
      print(payload);
      Response response = await dio
          .post("$BASE_URL/mobile/client/account/register", data: payload);
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getProfileData() async {
    try {
      Response response = await dio.get("$BASE_URL/mobile/client/profile");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> updateProfile(payload) async {
    try {
      Response response =
          await dio.put("$BASE_URL/mobile/client/profile", data: payload);
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getMyOrders({String? startDate, String? endDate}) async {
    try {
      Response response =
          await dio.get("$BASE_URL/mobile/client/shop-order/find");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }
  Future<DataResponse> getMyAddress() async {
    try {
      Response response =
          await dio.get("$BASE_URL/mobile/client/delivery-address/delivery-addresses");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }
  Future<DataResponse> deleteAddress({required String? id}) async {
    try {
      Response response =
          await dio.delete("$BASE_URL/mobile/client/delivery-address/delivery-address/$id");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getClientNotifications({String? query}) async {
    try {
      Response response =
          await dio.get("$BASE_URL/mobile/client/profile/notifications", queryParameters: {"filter": query});
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  /// Initiate payment - Wave payment
  Future<DataResponse> initiatePayment(Map<String, dynamic> payload) async {
    try {
      if (kDebugMode) {
        print("=== INITIATE PAYMENT PAYLOAD ===");
        print(payload);
      }
      
      // Create a new Dio instance without auth interceptor
      final paymentDio = Dio();
      paymentDio.options.headers['Content-Type'] = 'application/json';
      
      if (kDebugMode) {
        paymentDio.interceptors.add(LogInterceptor(
          responseBody: true,
          responseHeader: true,
          requestHeader: true,
          request: true,
          requestBody: true,
        ));
      }
      
      Response response = await paymentDio.post(
        "$BASE_URL/subscription/payment/initiate",
        data: payload,
      );
      
        print("=== PAYMENT INITIATION SUCCESS ===");
        print("Status: ${response.statusCode}");
        print("Data: ${response.data}");

      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("=== PAYMENT INITIATION ERROR ===");
        print("Exception occurred: $error");
        print("StackTrace: $stacktrace");
      }
      
      if (error is DioException && error.response != null) {
        return DataResponse(
          statusCode: error.response!.statusCode,
          statusMessage: error.response!.statusMessage ?? 'Erreur ${error.response!.statusCode}',
          data: error.response!.data,
        );
      }
      
      return DataResponse.withError(error);
    }
  }

  /// Accept payment - Activate subscription
  Future<DataResponse> acceptPayment(String paymentId, String shopId, String planName) async {
    try {
      if (kDebugMode) {
        print("=== ACCEPT PAYMENT ===");
        print("PaymentId: $paymentId");
        print("ShopId: $shopId");
        print("PlanName: $planName");
      }
      
      final paymentDio = Dio();
      paymentDio.options.headers['Content-Type'] = 'application/json';
      
      if (kDebugMode) {
        paymentDio.interceptors.add(LogInterceptor(
          responseBody: true,
          responseHeader: true,
          requestHeader: true,
          request: true,
          requestBody: true,
        ));
      }
      
      Response response = await paymentDio.post(
        "$BASE_URL/subscription/payment/accept/$paymentId?shopId=$shopId&planName=$planName",
      );
      
      if (kDebugMode) {
        print("=== PAYMENT ACCEPTED ===");
        print("Status: ${response.statusCode}");
      }
      
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("=== PAYMENT ACCEPT ERROR ===");
        print("Exception occurred: $error");
      }
      
      if (error is DioException && error.response != null) {
        return DataResponse(
          statusCode: error.response!.statusCode,
          statusMessage: error.response!.statusMessage ?? 'Erreur ${error.response!.statusCode}',
          data: error.response!.data,
        );
      }
      
      return DataResponse.withError(error);
    }
  }

  /// Reject payment
  Future<DataResponse> rejectPayment(String paymentId, String reason) async {
    try {
      if (kDebugMode) {
        print("=== REJECT PAYMENT ===");
        print("PaymentId: $paymentId");
        print("Reason: $reason");
      }
      
      final paymentDio = Dio();
      paymentDio.options.headers['Content-Type'] = 'application/json';
      
      if (kDebugMode) {
        paymentDio.interceptors.add(LogInterceptor(
          responseBody: true,
          responseHeader: true,
          requestHeader: true,
          request: true,
          requestBody: true,
        ));
      }
      
      Response response = await paymentDio.post(
        "$BASE_URL/subscription/payment/reject/$paymentId?reason=$reason",
      );
      
      if (kDebugMode) {
        print("=== PAYMENT REJECTED ===");
        print("Status: ${response.statusCode}");
      }
      
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("=== PAYMENT REJECT ERROR ===");
        print("Exception occurred: $error");
      }
      
      if (error is DioException && error.response != null) {
        return DataResponse(
          statusCode: error.response!.statusCode,
          statusMessage: error.response!.statusMessage ?? 'Erreur ${error.response!.statusCode}',
          data: error.response!.data,
        );
      }
      
      return DataResponse.withError(error);
    }
  }

  /// Complete onboarding - Send all data in one request
  Future<DataResponse> completeOnboarding(Map<String, dynamic> payload) async {
    try {
      if (kDebugMode) {
        print("=== ONBOARDING COMPLETION PAYLOAD ===");
        print(payload);
      }
      
      // Create a new Dio instance without the error interceptor to prevent logout on 401
      final onboardingDio = Dio();
      onboardingDio.options.headers['Content-Type'] = 'application/json';
      
      if (kDebugMode) {
        onboardingDio.interceptors.add(LogInterceptor(
          responseBody: true,
          responseHeader: true,
          requestHeader: true,
          request: true,
          requestBody: true,
        ));
      }
      
      Response response = await onboardingDio.post(
        "$BASE_URL/onboarding/complete",
        data: payload,
      );
      
      if (kDebugMode) {
        print("=== ONBOARDING COMPLETION SUCCESS ===");
        print("Status: ${response.statusCode}");
        print("Data: ${response.data}");
      }
      
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("=== ONBOARDING COMPLETION ERROR ===");
        print("Exception occurred: $error");
        print("StackTrace: $stacktrace");
      }
      
      // Handle DioException specifically
      if (error is DioException) {
        if (error.response != null) {
          // Return error response without triggering logout
          return DataResponse(
            statusCode: error.response!.statusCode,
            statusMessage: error.response!.statusMessage ?? 'Erreur ${error.response!.statusCode}',
            data: error.response!.data,
          );
        }
      }
      
      return DataResponse.withError(error);
    }
  }
}
