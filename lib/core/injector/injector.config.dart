// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:news_app/core/navigator/app_router.dart' as _i152;
import 'package:news_app/core/network/dio_settings.dart' as _i521;
import 'package:news_app/features/data/datasources/home_data_source.dart'
    as _i174;
import 'package:news_app/features/data/datasources/local_data_source.dart'
    as _i371;
import 'package:news_app/features/data/datasources/shared_pref_data_source.dart'
    as _i366;
import 'package:news_app/features/data/repositories_impl/auth_repository_impl.dart'
    as _i1031;
import 'package:news_app/features/data/repositories_impl/home_repository_impl.dart'
    as _i655;
import 'package:news_app/features/data/repositories_impl/shared_pref_repository_impl.dart'
    as _i437;
import 'package:news_app/features/data/services/auth_service.dart' as _i442;
import 'package:news_app/features/domain/repositories/auth_repository.dart'
    as _i25;
import 'package:news_app/features/domain/repositories/home_repository.dart'
    as _i152;
import 'package:news_app/features/domain/repositories/shared_pref_repository.dart'
    as _i344;
import 'package:news_app/features/domain/storage/register_module.dart' as _i630;
import 'package:news_app/features/domain/usecases/auth/google_sign_in_use_case.dart'
    as _i557;
import 'package:news_app/features/domain/usecases/auth/login_use_case.dart'
    as _i889;
import 'package:news_app/features/domain/usecases/auth/register_use_case.dart'
    as _i994;
import 'package:news_app/features/domain/usecases/auth/reset_password_use_case.dart'
    as _i203;
import 'package:news_app/features/presentation/state_management/auth/forgot_password/forgot_password_cubit.dart'
    as _i483;
import 'package:news_app/features/presentation/state_management/auth/google_sing_in/google_sign_in_cubit.dart'
    as _i595;
import 'package:news_app/features/presentation/state_management/auth/login/login_cubit.dart'
    as _i695;
import 'package:news_app/features/presentation/state_management/auth/register/register_cubit.dart'
    as _i84;
import 'package:news_app/features/presentation/state_management/main/category/category_cubit.dart'
    as _i8;
import 'package:news_app/features/presentation/state_management/main/check_auth/check_auth_cubit.dart'
    as _i956;
import 'package:news_app/features/presentation/state_management/main/home/home_bloc.dart'
    as _i1033;
import 'package:news_app/features/presentation/state_management/main/settings/settings_cubit.dart'
    as _i468;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioSettings = _$DioSettings();
    final registerModule = _$RegisterModule();
    gh.factory<_i361.Dio>(() => dioSettings.dio());
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i371.AuthLocalDataSource>(
      () => _i371.AuthLocalDataSourceImpl(gh<_i558.FlutterSecureStorage>()),
    );
    gh.factory<_i174.HomeDataSource>(
      () => _i174.HomeDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.factory<_i152.HomeRepository>(
      () => _i655.HomeRepositoryImpl(gh<_i174.HomeDataSource>()),
    );
    gh.factory<_i442.AuthService>(() => _i442.AuthServiceImpl());
    gh.factory<_i25.AuthRepository>(
      () => _i1031.AuthRepositoryImpl(gh<_i442.AuthService>()),
    );
    gh.lazySingleton<_i366.SharedPrefDataSource>(
      () => _i366.SettingsLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i8.CategoryCubit>(
      () => _i8.CategoryCubit(gh<_i152.HomeRepository>()),
    );
    gh.factory<_i557.GoogleSignInUseCase>(
      () => _i557.GoogleSignInUseCase(gh<_i25.AuthRepository>()),
    );
    gh.factory<_i889.LoginUseCase>(
      () => _i889.LoginUseCase(gh<_i25.AuthRepository>()),
    );
    gh.factory<_i994.RegisterUseCase>(
      () => _i994.RegisterUseCase(gh<_i25.AuthRepository>()),
    );
    gh.factory<_i203.ResetPasswordUseCase>(
      () => _i203.ResetPasswordUseCase(gh<_i25.AuthRepository>()),
    );
    gh.lazySingleton<_i344.SharedPrefRepository>(
      () => _i437.SettingsRepositoryImpl(gh<_i366.SharedPrefDataSource>()),
    );
    gh.factory<_i84.RegisterCubit>(
      () => _i84.RegisterCubit(
        gh<_i994.RegisterUseCase>(),
        gh<_i344.SharedPrefRepository>(),
      ),
    );
    gh.factory<_i483.ResetPasswordCubit>(
      () => _i483.ResetPasswordCubit(gh<_i203.ResetPasswordUseCase>()),
    );
    gh.lazySingleton<_i956.CheckAuthCubit>(
      () => _i956.CheckAuthCubit(gh<_i344.SharedPrefRepository>()),
    );
    gh.lazySingleton<_i152.AppRouter>(
      () => _i152.AppRouter(gh<_i956.CheckAuthCubit>()),
    );
    gh.factory<_i1033.HomeBloc>(
      () => _i1033.HomeBloc(
        gh<_i152.HomeRepository>(),
        gh<_i344.SharedPrefRepository>(),
      ),
    );
    gh.singleton<_i468.SettingsCubit>(
      () => _i468.SettingsCubit(gh<_i344.SharedPrefRepository>()),
    );
    gh.factory<_i595.GoogleSignInCubit>(
      () => _i595.GoogleSignInCubit(
        gh<_i557.GoogleSignInUseCase>(),
        gh<_i344.SharedPrefRepository>(),
      ),
    );
    gh.factory<_i695.LoginCubit>(
      () => _i695.LoginCubit(
        gh<_i889.LoginUseCase>(),
        gh<_i344.SharedPrefRepository>(),
      ),
    );
    return this;
  }
}

class _$DioSettings extends _i521.DioSettings {}

class _$RegisterModule extends _i630.RegisterModule {}
