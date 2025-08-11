import 'package:get_it/get_it.dart';

import '../data/datasources/chat_remote_data_source.dart';
import '../data/repositories/chat_repository_impl.dart';
import '../domain/repository/chat_repository.dart';
import '../domain/usecases/get_users.dart';
import '../domain/usecases/send_message.dart';
import '../domain/usecases/watch_messages.dart';
import '../domain/usecases/watch_active_chats.dart';

final GetIt sl = GetIt.instance;

Future<void> initChatDependencies() async {
  sl.registerLazySingleton<ChatRemoteDataSource>(
      () => ChatRemoteDataSourceImpl());
  sl.registerLazySingleton<ChatRepository>(
      () => ChatRepositoryImpl(sl<ChatRemoteDataSource>()));

  sl.registerLazySingleton<GetChatUsersUseCase>(
      () => GetChatUsersUseCase(sl<ChatRepository>()));
  sl.registerLazySingleton<SendMessageUseCase>(
      () => SendMessageUseCase(sl<ChatRepository>()));
  sl.registerLazySingleton<WatchMessagesUseCase>(
      () => WatchMessagesUseCase(sl<ChatRepository>()));
  sl.registerLazySingleton<WatchActiveChatsUseCase>(
      () => WatchActiveChatsUseCase(sl<ChatRepository>()));
}
