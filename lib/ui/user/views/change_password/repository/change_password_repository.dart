import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/user/views/change_password/model/change_password_request.dart';
import 'package:retrofit/dio.dart';

/// Abstract class for User module api calls
///
/// Write all the methods that need to be implemented in User service
/// here.
abstract class ChangePasswordRepository {
  Future<Result<HttpResponse, Exception>> requestChangePassword(
      ChangePasswordRequest changePasswordRequest);
}
