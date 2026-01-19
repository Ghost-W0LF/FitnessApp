import 'package:base_project/base/base.dart';
import 'package:base_project/ui/user/views/signup/model/signup_data.dart';

/// Abstract class for User module api calls
///
/// Write all the methods that need to be implemented in User service
/// here.
abstract class SignupRepository {
  Future<Result<SignupData, Exception>> requestSignup(
      {required String fullName,
      required String email,
      required String password});
}
