import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/r_service.dart';

class NestsEndpoint extends Endpoint {
  static const String _defaultSpecies = 'Caretta caretta';
  static const String _defaultRmu = 'Mediterranean';

  Future<NestAnalysis> analyze(
    Session session, {
    required String nestId,
    required List<NestReading> readings,
    String? species,
    String? rmu,
  }) async {
    if (readings.length < 10) {
      throw ArgumentError.value(
        readings.length,
        'readings.length',
        'au moins 10 mesures nécessaires',
      );
    }

    final r = RService();
    try {
      final result = await r.analyzeNest(
        nestId: nestId,
        species: species ?? _defaultSpecies,
        rmu: rmu ?? _defaultRmu,
        readings: readings
            .map((e) => (
                  minutesSinceLaying: e.minutesSinceLaying,
                  temperatureCelsius: e.temperatureCelsius,
                ))
            .toList(),
      );
      return NestAnalysis(
        nestId: result.nestId,
        species: result.species,
        rmu: result.rmu,
        readingCount: result.readingCount,
        incubationLengthMinutes: result.incubationLengthMinutes,
        tspBeginMinutes: result.tspBeginMinutes,
        tspEndMinutes: result.tspEndMinutes,
        tspLengthMinutes: result.tspLengthMinutes,
        tspMeanTemperatureCelsius: result.tspMeanTemperatureCelsius,
        tspGrowthWeightedTempCelsius: result.tspGrowthWeightedTempCelsius,
        maxTemperatureCelsius: result.maxTemperatureCelsius,
        maleFrequency: result.maleFrequency,
      );
    } finally {
      r.close();
    }
  }
}
