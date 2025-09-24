// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:community_alarm/base/cache_storage_service/cache_storage_service.dart'
    as _i969;
import 'package:community_alarm/base/utils/alice/alice_config.dart' as _i407;
import 'package:community_alarm/network/dio_service_module.dart' as _i98;
import 'package:community_alarm/network/network.dart' as _i219;
import 'package:community_alarm/ui/user/services/user_service.dart' as _i17;
import 'package:community_alarm/ui/user/views/change_password/repository/change_password_repository_impl.dart'
    as _i379;
import 'package:community_alarm/ui/user/views/forgot_password/repository/forgot_password_repository_impl.dart'
    as _i959;
import 'package:community_alarm/ui/user/views/login/repository/login_repository_impl.dart'
    as _i764;
import 'package:community_alarm/ui/user/views/signup/repository/signup_repository_impl.dart'
    as _i541;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final dioServiceModule = _$DioServiceModule();
    gh.lazySingleton<_i959.ForgotPasswordRepositoryImpl>(
      () => _i959.ForgotPasswordRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i541.SignupRepositoryImpl>(
      () => _i541.SignupRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i379.ChangePasswordRepositoryImpl>(
      () => _i379.ChangePasswordRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i764.LoginRepositoryImpl>(
      () => _i764.LoginRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i219.Dio>(() => dioServiceModule.dio());
    gh.lazySingleton<_i969.CacheStorageService>(
        () => _i969.CacheStorageService());
    gh.lazySingleton<_i407.AliceConfig>(() => _i407.AliceConfig());
    gh.lazySingleton<_i17.UserService>(() => _i17.UserService(gh<_i361.Dio>()));
    return this;
  }
}

class _$DioServiceModule extends _i98.DioServiceModule {}
