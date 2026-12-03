import 'package:core/core.dart';
import 'package:emergo_client/emergo_client.dart' as api;

import '../../domain/entities/calibration.dart';
import '../../domain/entities/movement.dart';
import '../../domain/entities/uncertainty.dart';
import '../../domain/repositories/datalogger_repository.dart';

class DataloggerRepositoryImpl implements DataloggerRepository {
  const DataloggerRepositoryImpl(this._client);

  final api.Client _client;

  @override
  Future<Result<DataloggerUncertainty>> uncertainty({
    required double maxTimeMinutes,
    required double sampleRateMinutes,
    required double accuracyCelsius,
    required double resolutionCelsius,
  }) async {
    try {
      final r = await _client.datalogger.uncertainty(
        maxTimeMinutes: maxTimeMinutes,
        sampleRateMinutes: sampleRateMinutes,
        accuracyCelsius: accuracyCelsius,
        resolutionCelsius: resolutionCelsius,
      );
      return Result.success(DataloggerUncertainty(
        maxTimeMinutes: r.maxTimeMinutes,
        sampleRateMinutes: r.sampleRateMinutes,
        accuracyCelsius: r.accuracyCelsius,
        resolutionCelsius: r.resolutionCelsius,
        widthCelsius: r.widthCelsius,
      ));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Result<DataloggerCalibration>> calibrate({
    required List<CalibrationPair> pairs,
    required List<RawLoggerReading> series,
  }) async {
    try {
      final r = await _client.datalogger.calibrate(
        pairs: pairs
            .map((p) => api.CalibrationPair(
                  controlCelsius: p.controlCelsius,
                  readCelsius: p.readCelsius,
                ))
            .toList(),
        series: series
            .map((s) => api.RawLoggerReading(
                  minutesFromStart: s.minutesFromStart,
                  readCelsius: s.readCelsius,
                ))
            .toList(),
      );
      return Result.success(DataloggerCalibration(
        pairCount: r.pairCount,
        seriesCount: r.seriesCount,
        corrected: r.corrected
            .map((c) => CalibratedReading(
                  minutesFromStart: c.minutesFromStart,
                  temperatureCelsius: c.temperatureCelsius,
                  seCelsius: c.seCelsius,
                ))
            .toList(),
      ));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Result<MovementAnalysis>> movement({
    required List<AccelerometerReading> readings,
    double? daysQuiet,
    double? skipDays,
    double? k,
    int? windowSize,
  }) async {
    try {
      final r = await _client.datalogger.movement(
        readings: readings
            .map((p) => api.AccelerometerReading(
                  secondsFromStart: p.secondsFromStart,
                  x: p.x,
                  y: p.y,
                  z: p.z,
                ))
            .toList(),
        daysQuiet: daysQuiet,
        skipDays: skipDays,
        k: k,
        windowSize: windowSize,
      );
      return Result.success(MovementAnalysis(
        inputPoints: r.inputPoints,
        pointCount: r.pointCount,
        daysQuiet: r.daysQuiet,
        windowSize: r.windowSize,
        points: r.points
            .map((p) => MovementPoint(
                  secondsFromStart: p.secondsFromStart,
                  movementStandardized: p.movementStandardized,
                  isPeak: p.isPeak,
                ))
            .toList(),
      ));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }
}
