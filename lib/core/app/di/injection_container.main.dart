part of 'injection_container.dart';

final locator = GetIt.instance;

Future<void> initDI() async {
  initRandomFox();
}

Future<void> initRandomFox() async {
  locator
    ..registerLazySingleton<Dio>(() => Dio())
    ..registerLazySingleton<RandomFoxRemoteDatasource>(
      () => RandomFoxRemoteDatasourceImpl(dio: locator<Dio>()),
    )
    ..registerLazySingleton<RandomFoxRepo>(
      () => RandomFoxRepoImpl(
        randomDogsRemoteDatasource: locator<RandomFoxRemoteDatasource>(),
      ),
    )
    ..registerLazySingleton<GetRandomFoxUsecase>(
      () => GetRandomFoxUsecase(randomFoxRepo: locator<RandomFoxRepo>()),
    )
    ..registerLazySingleton(
      () => FoxProvider(randomFoxUsecase: locator<GetRandomFoxUsecase>()),
    );
}
