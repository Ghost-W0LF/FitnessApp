import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/base/utils/alice/alice_config.dart';
import 'package:community_alarm/network/network.dart';
import 'package:community_alarm/network/network_interceptor.dart';
import 'package:injectable/injectable.dart';

@module
abstract class DioServiceModule {
  final int _defaultTimeOut = 60 * 1000;
  Dio? _dio;

  @lazySingleton
  Dio dio() {
    final options = BaseOptions(
      baseUrl: Constants.baseUrl,
      connectTimeout: Duration(milliseconds: _defaultTimeOut),
      receiveTimeout: Duration(milliseconds: _defaultTimeOut),
      sendTimeout: Duration(milliseconds: _defaultTimeOut),
    );

    _dio = Dio(options);
    _dio?.interceptors.addAll(
        [AuthInterceptor(), AwesomeDioInterceptor(), NetworkInterceptor()]);
    if (kDebugMode) {
      _dio?.interceptors.addAll([AliceConfig().alice.getDioInterceptor()]);
    }
    return _dio!;
  }
}
