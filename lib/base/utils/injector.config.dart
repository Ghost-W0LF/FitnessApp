// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:community_alarm/base/cache_storage_service/cache_storage_service.dart'
    as _i596;
import 'package:community_alarm/base/utils/alice/alice_config.dart' as _i222;
import 'package:community_alarm/network/dio_service_module.dart' as _i205;
import 'package:community_alarm/network/network.dart' as _i1057;
import 'package:community_alarm/ui/auth/repository/auth_repository.dart'
    as _i1019;
import 'package:community_alarm/ui/auth/repository/auth_repository_impl.dart'
    as _i918;
import 'package:community_alarm/ui/auth/service/auth_service.dart' as _i890;
import 'package:community_alarm/ui/user/services/user_service.dart' as _i809;
import 'package:community_alarm/ui/user/views/change_password/repository/change_password_repository_impl.dart'
    as _i329;
import 'package:community_alarm/ui/user/views/forgot_password/repository/forgot_password_repository_impl.dart'
    as _i767;
import 'package:community_alarm/ui/user/views/login/repository/login_repository_impl.dart'
    as _i972;
import 'package:community_alarm/ui/user/views/signup/repository/signup_repository_impl.dart'
    as _i400;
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
    gh.lazySingleton<_i767.ForgotPasswordRepositoryImpl>(
      () => _i767.ForgotPasswordRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i400.SignupRepositoryImpl>(
      () => _i400.SignupRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i329.ChangePasswordRepositoryImpl>(
      () => _i329.ChangePasswordRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i972.LoginRepositoryImpl>(
      () => _i972.LoginRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i1057.Dio>(() => dioServiceModule.dio());
    gh.lazySingleton<_i596.CacheStorageService>(
        () => _i596.CacheStorageService());
    gh.lazySingleton<_i222.AliceConfig>(() => _i222.AliceConfig());
    gh.lazySingleton<_i890.AuthService>(() => _i890.AuthService());
    gh.lazySingleton<_i809.UserService>(
        () => _i809.UserService(gh<_i361.Dio>()));
    gh.lazySingleton<_i1019.AuthRepository>(
        () => _i918.AuthRepositoryImpl(gh<_i890.AuthService>()));
    return this;
  }
}

class _$DioServiceModule extends _i205.DioServiceModule {}
