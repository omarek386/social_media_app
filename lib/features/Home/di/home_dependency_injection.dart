import 'package:get_it/get_it.dart';

import '../data/datasource/home_remote_datasource.dart';
import '../data/repository/post_repository_impl.dart';
import '../domain/repository/post_repository.dart';
import '../domain/usecases/add_comment.dart';
import '../domain/usecases/add_post.dart';
import '../domain/usecases/like_post.dart';
import '../domain/usecases/pick_image.dart';
import '../domain/usecases/watch_posts.dart';
import '../domain/usecases/watch_comments.dart';

final GetIt sl = GetIt.instance;

Future<void> initHomeDependencies() async {
  // Data source
  sl.registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<PostRepository>(
      () => PostRepositoryImpl(sl<HomeRemoteDataSource>()));

  // Use cases
  sl.registerLazySingleton<AddPostUseCase>(
      () => AddPostUseCase(sl<PostRepository>()));
  sl.registerLazySingleton<PickPostImageUseCase>(
      () => PickPostImageUseCase(sl<PostRepository>()));
  sl.registerLazySingleton<LikePostUseCase>(
      () => LikePostUseCase(sl<PostRepository>()));
  sl.registerLazySingleton<UnlikePostUseCase>(
      () => UnlikePostUseCase(sl<PostRepository>()));
  sl.registerLazySingleton<IsPostLikedUseCase>(
      () => IsPostLikedUseCase(sl<PostRepository>()));
  sl.registerLazySingleton<AddCommentUseCase>(
      () => AddCommentUseCase(sl<PostRepository>()));
  sl.registerLazySingleton<WatchPostsUseCase>(
      () => WatchPostsUseCase(sl<PostRepository>()));
  sl.registerLazySingleton<WatchCommentsUseCase>(
      () => WatchCommentsUseCase(sl<PostRepository>()));
}
