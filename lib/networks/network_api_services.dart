import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../values/urls.dart';
import 'app_exceptions.dart';
import 'base_api_services.dart';

class NetworkApiServices extends BaseApiServices {
  static final NetworkApiServices _instance = NetworkApiServices._internal();

  factory NetworkApiServices() => _instance;
  late Dio _dio;

  NetworkApiServices._internal() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        baseUrl: AppUrls.baseUrl,
      ),
    );

    if (kDebugMode) {
      _dio.interceptors.add(
        PrettyDioLogger(requestBody: true, responseBody: true),
      );
    }
  }

  Dio get dio => _dio;

  @override
  Future getApi({required String url, Map<String, dynamic>? qp}) async {
    try {
      Response response = await dio
          .get(url, queryParameters: qp)
          .timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        return response;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint("Error In Dio ${e.type.toString()}");
        debugPrint("Error In Dio ${e.message.toString()}");
      }
      String? errorMessage = e.response?.data is Map
          ? e.response?.data['message']
          : null;
      throwException(e.type, errorMessage ?? e.message.toString());
    }
  }

  dynamic throwException(DioExceptionType exception, String message) {
    switch (exception) {
      case DioExceptionType.badResponse:
        throw AppExceptions(message);
      case DioExceptionType.connectionTimeout:
        throw ConnectionTimeoutException(message);

      case DioExceptionType.receiveTimeout:
        throw ConnectionTimeoutException(message);

      case DioExceptionType.sendTimeout:
        throw ConnectionTimeoutException(message);
      case DioExceptionType.badCertificate:
        throw BadResponseException(message);
      case DioExceptionType.cancel:
        throw BadResponseException(message);
      case DioExceptionType.connectionError:
        throw ConnectionExceptions(message);
      case DioExceptionType.unknown:
        throw AppExceptions(message);
    }
  }
}
