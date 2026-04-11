import 'dart:math';
import 'package:dio/dio.dart';

class DioClient {
  final Dio dio;

  DioClient()
    : dio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      ) {
    dio.interceptors.add(ApiKeyInterceptor());
    dio.interceptors.add(FailureInterceptor());
  }
}

class ApiKeyInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['x-api-key'] =
        "pub_f8b146d5cf29fc743b3d6255cb879676e66fc065d47e9e12ad14c8b4f4058f11";
    handler.next(options);
  }
}

class FailureInterceptor extends Interceptor {
  final Random random = Random();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (random.nextInt(100) < 30) {
      handler.reject(
        DioException(requestOptions: options, error: "Simulated failure"),
      );
    } else {
      handler.next(options);
    }
  }
}
