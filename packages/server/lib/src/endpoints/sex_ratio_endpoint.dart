import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/r_service.dart';

class SexRatioEndpoint extends Endpoint {
  static const String _defaultSpecies = 'Eretmochelys imbricata';
  static const String _defaultRmu = 'Northwest Atlantic';

  Future<SexRatioPrediction> predict(
    Session session, {
    required double temperatureCelsius,
    String? species,
    String? rmu,
  }) async {
    if (temperatureCelsius < 15 || temperatureCelsius > 40) {
      throw ArgumentError.value(
        temperatureCelsius,
        'temperatureCelsius',
        'doit être entre 15 et 40 °C',
      );
    }

    final r = RService();
    try {
      final result = await r.predictSexRatio(
        temperatureCelsius: temperatureCelsius,
        species: species ?? _defaultSpecies,
        rmu: rmu ?? _defaultRmu,
      );
      return SexRatioPrediction(
        temperatureCelsius: result.temperatureCelsius,
        species: result.species,
        rmu: result.rmu,
        maleFrequency: result.maleFrequency,
        maleFrequencyLow: result.maleFrequencyLow,
        maleFrequencyHigh: result.maleFrequencyHigh,
      );
    } finally {
      r.close();
    }
  }
}
