import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/overview/presentation/pages/overview_page.dart';
import '../features/users/presentation/pages/users_page.dart';
import '../shared/shell/dashboard_shell.dart';
import 'routes.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: true)
GoRouter dashboardRouter(Ref ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: DashboardRoutes.overview,
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => DashboardShell(child: child),
        routes: [
          GoRoute(
            path: DashboardRoutes.overview,
            builder: (context, state) => const OverviewPage(),
          ),
          GoRoute(
            path: DashboardRoutes.users,
            builder: (context, state) => const UsersPage(),
          ),
        ],
      ),
    ],
  );
}
