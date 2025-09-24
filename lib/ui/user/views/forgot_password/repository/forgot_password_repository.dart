import 'package:community_alarm/base/base.dart';
import 'package:retrofit/dio.dart';

/// Abstract class for User module api calls
///
/// Write all the methods that need to be implemented in User service
/// here.
abstract class ForgotPasswordRepository {
  Future<Result<HttpResponse, Exception>> requestForgotPassword(
      {required String email});
}
