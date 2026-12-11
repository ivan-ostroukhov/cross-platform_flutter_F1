import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/driver/presentation/view/driver_detail_screen.dart';
import '../../features/driver/presentation/view/driver_home_screen.dart';
import '../../features/driver/presentation/view/favorites_screen.dart';
import '../layout/adaptive_shell.dart';
import '../layout/breakpoints.dart';

abstract final class AppRoutes {
  static const String list = '/drivers';
  static const String favorites = '/drivers/favorites';
  static String detail(String id) => '/drivers/$id';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.list,
  routes: [
    ShellRoute(
      builder: (context, state, child) => AdaptiveShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.list,
          pageBuilder: (context, state) =>
              _page(context, state, const DriverHomeScreen()),
          routes: [
            GoRoute(
              path: 'favorites',
              pageBuilder: (context, state) =>
                  _page(context, state, const FavoritesScreen()),
            ),
            GoRoute(
              path: ':id',
              pageBuilder: (context, state) {
                final id = state.pathParameters['id']!;
                return _page(
                  context,
                  state,
                  DriverDetailScreen(key: ValueKey(id), driverId: id),
                );
              },
            ),
          ],
        ),
      ],
    ),
  ],
);

Page<void> _page(BuildContext context, GoRouterState state, Widget child) {
  if (Breakpoints.isExpanded(context)) {
    return NoTransitionPage(key: state.pageKey, child: child);
  }
  return MaterialPage(key: state.pageKey, child: child);
}
