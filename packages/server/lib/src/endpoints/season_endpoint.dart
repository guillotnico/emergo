import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/r_service.dart';

class SeasonEndpoint extends Endpoint {
  static const String _defaultSpecies = 'Caretta caretta';
  static const String _defaultRmu = 'Mediterranean';
  static const int _defaultSkipHours = 48;

  Future<SeasonSimulation> simulate(
    Session session, {
    required List<SeasonReading> readings,
    String? species,
    String? rmu,
    int? skipHours,
  }) async {
    if (readings.length < 100) {
      throw ArgumentError.value(
        readings.length,
        'readings.length',
        'au moins 100 mesures nécessaires pour simuler une saison',
      );
    }

    final r = RService();
    try {
      final result = await r.simulateSeason(
        readings: readings
            .map((e) => (
                  minutesFromStart: e.minutesFromStart,
                  temperatureCelsius: e.temperatureCelsius,
                ))
            .toList(),
        species: species ?? _defaultSpecies,
        rmu: rmu ?? _defaultRmu,
        skipHours: skipHours ?? _defaultSkipHours,
      );
      return SeasonSimulation(
        species: result.species,
        rmu: result.rmu,
        skipHours: result.skipHours,
        inputPoints: result.inputPoints,
        pointCount: result.pointCount,
        points: result.points
            .map(
              (p) => SeasonPoint(
                layingMinuteFromStart: p.layingMinuteFromStart,
                incubationLengthMinutes: p.incubationLengthMinutes,
                tspTemperatureCelsius: p.tspTemperatureCelsius,
                maleFrequency: p.maleFrequency,
              ),
            )
            .toList(),
      );
    } finally {
      r.close();
    }
  }
}
