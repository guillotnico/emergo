import 'package:core/core.dart';

import '../entities/calibration.dart';
import '../entities/movement.dart';
import '../entities/uncertainty.dart';

abstract interface class DataloggerRepository {
  Future<Result<DataloggerUncertainty>> uncertainty({
    required double maxTimeMinutes,
    required double sampleRateMinutes,
    required double accuracyCelsius,
    required double resolutionCelsius,
  });

  Future<Result<DataloggerCalibration>> calibrate({
    required List<CalibrationPair> pairs,
    required List<RawLoggerReading> series,
  });

  Future<Result<MovementAnalysis>> movement({
    required List<AccelerometerReading> readings,
    double? daysQuiet,
    double? skipDays,
    double? k,
    int? windowSize,
  });
}
