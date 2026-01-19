import 'package:base_project/app/app.locator.dart';
import 'package:base_project/base/cache_storage_service/repository/cache_repository_impl.dart';

class CacheHelper {
  CacheHelper._();

  static final cacheStorage = locator<CacheStorageRepositoryImpl>();
}