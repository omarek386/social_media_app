import 'package:get_it/get_it.dart';

import '../../features/Authentication/di/auth_dependency_injection.dart';
import '../../features/Home/di/home_dependency_injection.dart';
import '../../features/Chats/di/chat_dependency_injection.dart';

/// Service locator instance
final GetIt sl = GetIt.instance;

/// Initialize all application dependencies
Future<void> initDependencies() async {
  // Initialize authentication dependencies
  await initAuthDependencies();

  // Home feature
  await initHomeDependencies();
  await initChatDependencies();
  // await initProfileDependencies();
  // await initChatDependencies();
}
