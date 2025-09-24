import 'package:community_alarm/ui/user/views/change_password/model/change_password_request.dart';
import 'package:community_alarm/ui/user/views/forgot_password/model/forgot_password_request.dart';
import 'package:community_alarm/ui/user/views/login/model/login_request.dart';
import 'package:community_alarm/ui/user/views/login/model/login_response.dart';
import 'package:community_alarm/ui/user/views/signup/model/signup_request.dart';
import 'package:community_alarm/ui/user/views/signup/model/signup_response.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'user_service.g.dart';

/// UserService for module user
///
/// Register this service in base_locator.dart otherwise it will not work
@lazySingleton
@RestApi()
abstract class UserService {
  @factoryMethod
  factory UserService(Dio dio) = _UserService;

  @POST('/api/login/')
  Future<LoginResponse> requestLogin(@Body() LoginRequest loginRequest);

  @POST("/api/signup/")
  Future<SignupResponse> requestSignup(@Body() SignupRequest signupRequest);

  @POST("/account/reset_password/")
  Future<HttpResponse> requestForgotPassword(
      @Body() ForgotPasswordRequest forgotPasswordRequest);

  @POST("/account/set_password/")
  Future<HttpResponse> requestChangePassword(
      @Body() ChangePasswordRequest changePasswordRequest);

  @POST("/user/logout/")
  Future<HttpResponse> requestLogout();

  @POST("/user/delete/")
  Future<HttpResponse> requestDeleteAccount();

  @DELETE("/device/{id}/")
  Future<HttpResponse> requestRemoveAccountSession(@Path() String id);
}
