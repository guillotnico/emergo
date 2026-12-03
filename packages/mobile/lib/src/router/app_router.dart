import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/datalogger/presentation/pages/calibration_page.dart';
import '../features/datalogger/presentation/pages/datalogger_tools_page.dart';
import '../features/datalogger/presentation/pages/movement_page.dart';
import '../features/datalogger/presentation/pages/uncertainty_page.dart';
import '../features/hatching_success/presentation/pages/hatching_success_page.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/nest_analysis/presentation/pages/nest_analysis_page.dart';
import '../features/nests/presentation/pages/nest_detail_page.dart';
import '../features/nests/presentation/pages/nests_page.dart';
import '../features/settings/presentation/pages/settings_page.dart';
import '../features/season_simulation/presentation/pages/season_simulation_page.dart';
import '../features/sex_ratio/presentation/pages/sex_ratio_page.dart';
import 'routes.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.nests,
        builder: (context, state) => const NestsPage(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (context, state) => NestDetailPage(
              nestId: state.pathParameters['id']!,
            ),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.sexRatio,
        builder: (context, state) => const SexRatioPage(),
      ),
      GoRoute(
        path: AppRoutes.nestAnalysis,
        builder: (context, state) => const NestAnalysisPage(),
      ),
      GoRoute(
        path: AppRoutes.seasonSimulation,
        builder: (context, state) => const SeasonSimulationPage(),
      ),
      GoRoute(
        path: AppRoutes.hatchingSuccess,
        builder: (context, state) => const HatchingSuccessPage(),
      ),
      GoRoute(
        path: AppRoutes.dataloggerTools,
        builder: (context, state) => const DataloggerToolsPage(),
      ),
      GoRoute(
        path: AppRoutes.dataloggerUncertainty,
        builder: (context, state) => const UncertaintyPage(),
      ),
      GoRoute(
        path: AppRoutes.dataloggerCalibration,
        builder: (context, state) => const CalibrationPage(),
      ),
      GoRoute(
        path: AppRoutes.dataloggerMovement,
        builder: (context, state) => const MovementPage(),
      ),
    ],
  );
}
