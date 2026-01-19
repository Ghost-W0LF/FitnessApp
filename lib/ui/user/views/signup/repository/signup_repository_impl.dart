import 'package:base_project/app/app.locator.dart';
import 'package:base_project/base/base.dart';
import 'package:base_project/ui/user/services/user_service.dart';
import 'package:base_project/ui/user/views/signup/model/signup_data.dart';
import 'package:base_project/ui/user/views/signup/model/signup_request.dart';
import 'package:base_project/ui/user/views/signup/model/signup_response.dart';
import 'package:base_project/ui/user/views/signup/repository/signup_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SignupRepositoryImpl implements SignupRepository {
  final _signupService = locator<UserService>();

  @override
  Future<Result<SignupData, Exception>> requestSignup(
      {required String fullName,
      required String email,
      required String password}) async {
    return _signupService
        .requestSignup(
            SignupRequest(fullName: fullName, email: email, password: password))
        .then((value) => Success(SignupData.fromSignupRespone(value)),
            onError: (exception) =>
                Failure<SignupResponse, Exception>(exception));
  }

  @disposeMethod
  void dispose() {}
}
