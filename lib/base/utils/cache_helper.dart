import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/base/cache_storage_service/repository/cache_repository_impl.dart';

class CacheHelper {
  CacheHelper._();

  static final cacheStorage = locator<CacheStorageRepositoryImpl>();
}