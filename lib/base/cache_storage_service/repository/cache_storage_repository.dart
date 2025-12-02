import 'package:community_alarm/ui/user/views/login/model/login_data.dart';

abstract class CacheStorageRepository {
  // Future<void> saveLoginResponse(CacheUserModel response);
  // Future<CacheUserModel> fetchSavedLoginResponse();
  // Future<String?> getUserId();
  Future<void> saveLoginResponse(LoginData response);
  Future<String?> fetchToken();
  Future<void> saveHasRunBefore();
  Future<bool> fetchHasRunBefore();
  Future<void> deleteAll();
  Future<void> deleteLoginResponse();
  Future<void> clearSecureStorage();
  Future<void> saveFcmToken(String token);
  Future<String?> fetchFcmToken();
}
