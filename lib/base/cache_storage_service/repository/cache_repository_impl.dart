import 'package:base_project/app/app.locator.dart';
import 'package:base_project/base/cache_storage_service/cache_storage_service.dart';
import 'package:base_project/base/cache_storage_service/repository/cache_storage_repository.dart';
import 'package:base_project/ui/user/views/login/model/login_data.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CacheStorageRepositoryImpl implements CacheStorageRepository {
  final _cacheStorage = locator<CacheStorageService>();
  
  @override
  Future<void> clearSecureStorage() async {
    await _cacheStorage.deleteAll();
  }
  
  @override
  Future<void> deleteAll() async {
    await _cacheStorage.deleteAll();
  }
  
  @override
  Future<void> deleteLoginResponse() async {
    await _cacheStorage.deleteLoginResponse();
  }
  
  @override
  Future<String?> fetchFcmToken() {
    return _cacheStorage.fetchFcmToken();
  }
  
  @override
  Future<bool> fetchHasRunBefore() {
    return _cacheStorage.fetchHasRunBefore();
  }
  

  
  @override
  Future<void> saveFcmToken(String token) {
    return _cacheStorage.saveFcmToken(token);
  }
  
  @override
  Future<void> saveHasRunBefore() {
    return _cacheStorage.saveHasRunBefore();
  }
  
  @override
  Future<void> saveLoginResponse(LoginData response) async {
    await _cacheStorage.saveLoginResponse(response);
  }
  
  @override
  Future<String?> fetchToken() async{
    return await _cacheStorage.fetchToken();
  }
}