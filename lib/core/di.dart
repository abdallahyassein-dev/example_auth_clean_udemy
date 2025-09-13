import 'package:dio/dio.dart';
import 'package:example_auth_clean_udemy/features/auth/data/data_source/login_data_source.dart';
import 'package:example_auth_clean_udemy/features/auth/data/repo/auth_repo.dart';
import 'package:example_auth_clean_udemy/features/auth/domain/repo/base_login_repo.dart';
import 'package:example_auth_clean_udemy/features/auth/domain/usecase/login_use_case.dart';
import 'package:example_auth_clean_udemy/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// Presentation Layer
  sl.registerFactory(() => AuthCubit(sl()));

  /// Domain Layer
  sl.registerLazySingleton(() => LoginUseCase(sl()));

  /// Data Layer
  sl.registerLazySingleton<BaseLoginRepo>(() => AuthRepo(sl()));

  sl.registerLazySingleton<BaseRemoteLoginDataSource>(
    () => RemoteLoginDataSource(sl()),
  );

  /// External
  sl.registerLazySingleton(() => Dio());
}
