import 'package:go_router/go_router.dart';

import '../utils/global_variable.dart';
import 'navigation_routes.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: GlobalVariable.globalScaffoldKey,
    routes: AppRoutes.routes,
  );
}
