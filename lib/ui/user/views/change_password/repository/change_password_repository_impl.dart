import 'package:base_project/app/app.locator.dart';
import 'package:base_project/base/base.dart';
import 'package:base_project/ui/user/services/user_service.dart';
import 'package:base_project/ui/user/views/change_password/model/change_password_request.dart';
import 'package:base_project/ui/user/views/change_password/repository/change_password_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/dio.dart';

@lazySingleton
class ChangePasswordRepositoryImpl implements ChangePasswordRepository {
  final _userService = locator<UserService>();
  @disposeMethod
  void dispose() {}

  @override
  Future<Result<HttpResponse, Exception>> requestChangePassword(
      ChangePasswordRequest changePasswordRequest) {
    return _userService.requestChangePassword(changePasswordRequest).then(
        (value) => Success(value),
        onError: (exception) =>
            Failure<HttpResponse, Exception>.fromException(exception));
  }
}
