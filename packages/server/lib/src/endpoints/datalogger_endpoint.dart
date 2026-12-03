import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/r_service.dart';

class DataloggerEndpoint extends Endpoint {
  Future<DataloggerUncertainty> uncertainty(
    Session session, {
    required double maxTimeMinutes,
    required double sampleRateMinutes,
    required double accuracyCelsius,
    required double resolutionCelsius,
  }) async {
    final r = RService();
    try {
      final result = await r.uncertaintyDatalogger(
        maxTimeMinutes: maxTimeMinutes,
        sampleRateMinutes: sampleRateMinutes,
        accuracyCelsius: accuracyCelsius,
        resolutionCelsius: resolutionCelsius,
      );
      return DataloggerUncertainty(
        maxTimeMinutes: result.maxTimeMinutes,
        sampleRateMinutes: result.sampleRateMinutes,
        accuracyCelsius: result.accuracyCelsius,
        resolutionCelsius: result.resolutionCelsius,
        widthCelsius: result.widthCelsius,
      );
    } finally {
      r.close();
    }
  }

  Future<DataloggerCalibration> calibrate(
    Session session, {
    required List<CalibrationPair> pairs,
    required List<RawLoggerReading> series,
  }) async {
    if (pairs.length < 3) {
      throw ArgumentError.value(
        pairs.length,
        'pairs.length',
        'au moins 3 points d\'étalonnage',
      );
    }
    if (series.isEmpty) {
      throw ArgumentError.value(
        series.length,
        'series.length',
        'série vide',
      );
    }

    final r = RService();
    try {
      final result = await r.calibrateDatalogger(
        pairs: pairs
            .map((p) => (
                  controlCelsius: p.controlCelsius,
                  readCelsius: p.readCelsius,
                ))
            .toList(),
        series: series
            .map((s) => (
                  minutesFromStart: s.minutesFromStart,
                  readCelsius: s.readCelsius,
                ))
            .toList(),
      );
      return DataloggerCalibration(
        pairCount: result.pairCount,
        seriesCount: result.seriesCount,
        corrected: result.corrected
            .map((c) => CalibratedReading(
                  minutesFromStart: c.minutesFromStart,
                  temperatureCelsius: c.temperatureCelsius,
                  seCelsius: c.seCelsius,
                ))
            .toList(),
      );
    } finally {
      r.close();
    }
  }

  Future<MovementAnalysis> movement(
    Session session, {
    required List<AccelerometerReading> readings,
    double? daysQuiet,
    double? skipDays,
    double? k,
    int? windowSize,
  }) async {
    if (readings.length < 30) {
      throw ArgumentError.value(
        readings.length,
        'readings.length',
        'au moins 30 mesures accéléromètre',
      );
    }

    final r = RService();
    try {
      final result = await r.analyzeMovement(
        readings: readings
            .map((p) => (
                  secondsFromStart: p.secondsFromStart,
                  x: p.x,
                  y: p.y,
                  z: p.z,
                ))
            .toList(),
        daysQuiet: daysQuiet ?? 2,
        skipDays: skipDays ?? 0.5,
        k: k ?? 4,
        windowSize: windowSize ?? 15,
      );
      return MovementAnalysis(
        inputPoints: result.inputPoints,
        pointCount: result.pointCount,
        daysQuiet: result.daysQuiet,
        windowSize: result.windowSize,
        points: result.points
            .map((p) => MovementPoint(
                  secondsFromStart: p.secondsFromStart,
                  movementStandardized: p.movementStandardized,
                  isPeak: p.isPeak,
                ))
            .toList(),
      );
    } finally {
      r.close();
    }
  }
}
