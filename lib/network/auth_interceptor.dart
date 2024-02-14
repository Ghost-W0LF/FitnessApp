import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    options.headers.addAll({"AppVersion": "3.4.9", "DeviceType": "1"});

    super.onRequest(options, handler);
  }
}
