import 'package:get_it/get_it.dart';

import '../../features/Authentication/di/auth_dependency_injection.dart';

/// Service locator instance
final GetIt sl = GetIt.instance;

/// Initialize all application dependencies
Future<void> initDependencies() async {
  // Initialize authentication dependencies
  await initAuthDependencies();

  // TODO: Add other feature dependencies here
  // await initHomeDependencies();
  // await initProfileDependencies();
  // await initChatDependencies();
}
