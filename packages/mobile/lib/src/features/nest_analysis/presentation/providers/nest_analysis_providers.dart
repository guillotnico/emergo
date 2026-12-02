import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../sex_ratio/presentation/providers/sex_ratio_providers.dart';
import '../../data/repositories/nest_analysis_repository_impl.dart';
import '../../domain/entities/nest_analysis.dart';
import '../../domain/entities/nest_reading.dart';
import '../../domain/repositories/nest_analysis_repository.dart';

part 'nest_analysis_providers.g.dart';

@Riverpod(keepAlive: true)
NestAnalysisRepository nestAnalysisRepository(Ref ref) =>
    NestAnalysisRepositoryImpl(ref.watch(apiClientProvider));

@riverpod
class NestAnalysisController extends _$NestAnalysisController {
  @override
  AsyncValue<NestAnalysis?> build() => const AsyncData(null);

  Future<void> analyze({
    required String nestId,
    required List<NestReading> readings,
    String? species,
    String? rmu,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(nestAnalysisRepositoryProvider).analyze(
          nestId: nestId,
          readings: readings,
          species: species,
          rmu: rmu,
        );
    state = result.when(
      success: (value) => AsyncData<NestAnalysis?>(value),
      failure: (f) => AsyncError<NestAnalysis?>(f, StackTrace.current),
    );
  }
}
