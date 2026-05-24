import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hotel_order_app/modules/login/domain/usecase/login_usecase.dart';

import '../data/datasource/auth_remote_datasource.dart';
import '../data/repository/auth_repository_impl.dart';
import '../domain/repository/auth_repository.dart';
import '../presentation/bloc/login_bloc.dart';

final sl = GetIt.instance;

Future<void> initAuthInjection() async {

  sl.registerLazySingleton<Dio>(
        () => Dio(
      BaseOptions(
        baseUrl: "https://your-api-url.com/api",
      ),
    ),
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(sl()),
  );

  sl.registerLazySingleton(
        () => LoginUseCase(sl()),
  );

  sl.registerFactory(
        () => LoginBloc(sl()),
  );
}