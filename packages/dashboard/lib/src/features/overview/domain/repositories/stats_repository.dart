import 'package:core/core.dart';

import '../entities/dashboard_stats.dart';

abstract interface class StatsRepository {
  Future<Result<DashboardStats>> getDashboardStats();
}
