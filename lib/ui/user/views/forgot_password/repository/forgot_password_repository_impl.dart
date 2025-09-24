import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/user/services/user_service.dart';
import 'package:community_alarm/ui/user/views/forgot_password/model/forgot_password_request.dart';
import 'package:community_alarm/ui/user/views/forgot_password/repository/forgot_password_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/dio.dart';

@lazySingleton
class ForgotPasswordRepositoryImpl implements ForgotPasswordRepository {
  final _forgotPasswordService = locator<UserService>();

  @override
  Future<Result<HttpResponse, Exception>> requestForgotPassword(
      {required String email}) async {
    return _forgotPasswordService
        .requestForgotPassword(ForgotPasswordRequest(email: email))
        .then((value) => Success(value),
            onError: (exception) =>
                Failure<HttpResponse, Exception>.fromException(exception));
  }

  @disposeMethod
  void dispose() {}
}
