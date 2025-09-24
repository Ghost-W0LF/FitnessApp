import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/user/services/user_service.dart';
import 'package:community_alarm/ui/user/views/login/model/login_data.dart';
import 'package:community_alarm/ui/user/views/login/model/login_request.dart';
import 'package:community_alarm/ui/user/views/login/repository/login_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoginRepositoryImpl implements LoginRepository {
  final _loginService = locator<UserService>();

  @override
  Future<Result<LoginData, Exception>> requestLogin(
      {required String username, required String password}) async {
    return _loginService
        .requestLogin(LoginRequest(username: username, password: password))
        .then((value) => Success(LoginData.fromLoginResponse(value)),
            onError: (exception) =>
                Failure<LoginData, Exception>.fromException(exception));
  }

  @disposeMethod
  void dispose() {}
}
