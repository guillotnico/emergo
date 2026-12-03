import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../sex_ratio/presentation/providers/sex_ratio_providers.dart';
import '../../data/repositories/datalogger_repository_impl.dart';
import '../../domain/entities/calibration.dart';
import '../../domain/entities/movement.dart';
import '../../domain/entities/uncertainty.dart';
import '../../domain/repositories/datalogger_repository.dart';

part 'datalogger_providers.g.dart';

@Riverpod(keepAlive: true)
DataloggerRepository dataloggerRepository(Ref ref) =>
    DataloggerRepositoryImpl(ref.watch(apiClientProvider));

@riverpod
class UncertaintyController extends _$UncertaintyController {
  @override
  AsyncValue<DataloggerUncertainty?> build() => const AsyncData(null);

  Future<void> compute({
    required double maxTimeMinutes,
    required double sampleRateMinutes,
    required double accuracyCelsius,
    required double resolutionCelsius,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(dataloggerRepositoryProvider).uncertainty(
          maxTimeMinutes: maxTimeMinutes,
          sampleRateMinutes: sampleRateMinutes,
          accuracyCelsius: accuracyCelsius,
          resolutionCelsius: resolutionCelsius,
        );
    state = result.when(
      success: (value) => AsyncData<DataloggerUncertainty?>(value),
      failure: (f) =>
          AsyncError<DataloggerUncertainty?>(f, StackTrace.current),
    );
  }
}

@riverpod
class CalibrationController extends _$CalibrationController {
  @override
  AsyncValue<DataloggerCalibration?> build() => const AsyncData(null);

  Future<void> calibrate({
    required List<CalibrationPair> pairs,
    required List<RawLoggerReading> series,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(dataloggerRepositoryProvider).calibrate(
          pairs: pairs,
          series: series,
        );
    state = result.when(
      success: (value) => AsyncData<DataloggerCalibration?>(value),
      failure: (f) =>
          AsyncError<DataloggerCalibration?>(f, StackTrace.current),
    );
  }
}

@riverpod
class MovementController extends _$MovementController {
  @override
  AsyncValue<MovementAnalysis?> build() => const AsyncData(null);

  Future<void> analyze({
    required List<AccelerometerReading> readings,
    double? daysQuiet,
    double? skipDays,
    double? k,
    int? windowSize,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(dataloggerRepositoryProvider).movement(
          readings: readings,
          daysQuiet: daysQuiet,
          skipDays: skipDays,
          k: k,
          windowSize: windowSize,
        );
    state = result.when(
      success: (value) => AsyncData<MovementAnalysis?>(value),
      failure: (f) => AsyncError<MovementAnalysis?>(f, StackTrace.current),
    );
  }
}
