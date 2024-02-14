// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:baseapp/base/cache_storage_service/cache_storage_service.dart'
    as _i3;
import 'package:baseapp/network/dio_service_module.dart' as _i11;
import 'package:baseapp/network/network.dart' as _i5;
import 'package:baseapp/ui/user/services/user_service.dart' as _i9;
import 'package:baseapp/ui/user/views/change_password/repository/change_password_repository_impl.dart'
    as _i4;
import 'package:baseapp/ui/user/views/forgot_password/repository/forgot_password_repository_impl.dart'
    as _i6;
import 'package:baseapp/ui/user/views/login/repository/login_repository_impl.dart'
    as _i7;
import 'package:baseapp/ui/user/views/signup/repository/signup_repository_impl.dart'
    as _i8;
import 'package:dio/dio.dart' as _i10;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final dioServiceModule = _$DioServiceModule();
    gh.lazySingleton<_i3.CacheStorageService>(() => _i3.CacheStorageService());
    gh.lazySingleton<_i4.ChangePasswordRepositoryImpl>(
      () => _i4.ChangePasswordRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i5.Dio>(() => dioServiceModule.dio());
    gh.lazySingleton<_i6.ForgotPasswordRepositoryImpl>(
      () => _i6.ForgotPasswordRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i7.LoginRepositoryImpl>(
      () => _i7.LoginRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i8.SignupRepositoryImpl>(
      () => _i8.SignupRepositoryImpl(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i9.UserService>(() => _i9.UserService(gh<_i10.Dio>()));
    return this;
  }
}

class _$DioServiceModule extends _i11.DioServiceModule {}
