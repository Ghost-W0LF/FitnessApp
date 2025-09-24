import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/user/views/login/model/login_data.dart';

/// Abstract class for User module api calls
///
/// Write all the methods that need to be implemented in User service
/// here.
abstract class LoginRepository {
  Future<Result<LoginData, Exception>> requestLogin(
      {required String username, required String password});
}
