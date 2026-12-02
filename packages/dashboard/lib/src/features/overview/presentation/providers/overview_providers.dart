import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/dashboard_stats.dart';
import '../../domain/repositories/stats_repository.dart';

part 'overview_providers.g.dart';

@Riverpod(keepAlive: true)
StatsRepository statsRepository(Ref ref) {
  throw UnimplementedError(
    'Override statsRepository avec une impl concrète (Serverpod client) '
    'dans le ProviderScope du dashboard.',
  );
}

@riverpod
Future<DashboardStats> dashboardStats(Ref ref) async {
  final result = await ref.watch(statsRepositoryProvider).getDashboardStats();
  return result.when(
    success: (value) => value,
    failure: (f) => throw f,
  );
}
