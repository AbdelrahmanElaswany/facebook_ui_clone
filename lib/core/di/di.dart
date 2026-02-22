
import 'package:facebook_ui_clone/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:facebook_ui_clone/features/home/data/repos/home_repo_implementation.dart';
import 'package:facebook_ui_clone/features/home/domain/repos/home_repo.dart';
import 'package:facebook_ui_clone/features/home/domain/use_cases/get_posts_use_case.dart';
import 'package:facebook_ui_clone/features/home/domain/use_cases/get_reels_use_case.dart';
import 'package:facebook_ui_clone/features/home/domain/use_cases/get_stories_use_case.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> dependencyInit() async {

  // Data sources
  sl.registerLazySingleton<HomeRemoteDataSource>(() => HomeRemoteDataSourceImplementation());

  // Repository
  sl.registerLazySingleton<HomeRepo>(() => HomeRepoImplementation(remoteDataSource: sl()));

  // UseCases
  sl.registerLazySingleton(() => GetPostsUseCase(repo: sl()));
  sl.registerLazySingleton(() => GetReelsUseCase(repo: sl()));
  sl.registerLazySingleton(() => GetStoriesUseCase(repo: sl()));

  // Cubit
  sl.registerFactory(() => HomeCubit(getPostsUseCase: sl(),getReelsUseCase: sl(),getStoriesUseCase: sl()));
}
