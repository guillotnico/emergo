import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../sex_ratio/presentation/providers/sex_ratio_providers.dart';
import '../../data/repositories/season_repository_impl.dart';
import '../../domain/entities/season_simulation.dart';
import '../../domain/repositories/season_repository.dart';

part 'season_providers.g.dart';

@Riverpod(keepAlive: true)
SeasonRepository seasonRepository(Ref ref) =>
    SeasonRepositoryImpl(ref.watch(apiClientProvider));

@riverpod
class SeasonController extends _$SeasonController {
  @override
  AsyncValue<SeasonSimulation?> build() => const AsyncData(null);

  Future<void> simulate({
    required List<SeasonReadingInput> readings,
    String? species,
    String? rmu,
    int? skipHours,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(seasonRepositoryProvider).simulate(
          readings: readings,
          species: species,
          rmu: rmu,
          skipHours: skipHours,
        );
    state = result.when(
      success: (value) => AsyncData<SeasonSimulation?>(value),
      failure: (f) => AsyncError<SeasonSimulation?>(f, StackTrace.current),
    );
  }
}
