import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/dashboard/dashboard_screen.dart';
import '../../features/bom/screens/bom_list_screen.dart';
import '../../features/bom/screens/bom_form_screen.dart';
import '../../features/bom/screens/bom_detail_screen.dart';
import '../../features/batch/screens/batch_list_screen.dart';
import '../../features/batch/screens/batch_form_screen.dart';
import '../../features/batch/screens/batch_detail_screen.dart';
import '../../features/production/screens/production_completion_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: false,
    routes: [
      ShellRoute(
        builder: (context, state, child) => DashboardScreen(child: child),
        routes: [
          GoRoute(
            path: '/',
            redirect: (_, __) => '/boms',
          ),
          GoRoute(
            path: '/boms',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: BomListScreen(),
            ),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const BomFormScreen(),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return BomDetailScreen(bomId: id);
                },
              ),
              GoRoute(
                path: ':id/edit',
                builder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return BomFormScreen(bomId: id);
                },
              ),
            ],
          ),
          GoRoute(
            path: '/batches',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: BatchListScreen(),
            ),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const BatchFormScreen(),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return BatchDetailScreen(batchId: id);
                },
              ),
              GoRoute(
                path: ':id/complete',
                builder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return ProductionCompletionScreen(batchId: id);
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
