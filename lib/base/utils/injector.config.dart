// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:srhct_demo/base/cache_storage_service/cache_storage_service.dart'
    as _i782;
import 'package:srhct_demo/base/utils/alice/alice_config.dart' as _i157;
import 'package:srhct_demo/network/dio_service_module.dart' as _i475;
import 'package:srhct_demo/network/network.dart' as _i1062;
import 'package:srhct_demo/ui/user/services/user_service.dart' as _i629;
import 'package:srhct_demo/ui/user/views/change_password/repository/change_password_repository_impl.dart'
    as _i1042;
import 'package:srhct_demo/ui/user/views/forgot_password/repository/forgot_password_repository_impl.dart'
    as _i575;
import 'package:srhct_demo/ui/user/views/login/repository/login_repository_impl.dart'
    as _i461;
import 'package:srhct_demo/ui/user/views/signup/repository/signup_repository_impl.dart'
    as _i202;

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
    gh.lazySingleton<_i575.ForgotPasswordRepositoryImpl>(
      () => _i575.ForgotPasswordRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i202.SignupRepositoryImpl>(
      () => _i202.SignupRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i1042.ChangePasswordRepositoryImpl>(
      () => _i1042.ChangePasswordRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i461.LoginRepositoryImpl>(
      () => _i461.LoginRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i1062.Dio>(() => dioServiceModule.dio());
    gh.lazySingleton<_i782.CacheStorageService>(
        () => _i782.CacheStorageService());
    gh.lazySingleton<_i157.AliceConfig>(() => _i157.AliceConfig());
    gh.lazySingleton<_i629.UserService>(
        () => _i629.UserService(gh<_i361.Dio>()));
    return this;
  }
}

class _$DioServiceModule extends _i475.DioServiceModule {}
