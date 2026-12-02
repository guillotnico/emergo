import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/r_service.dart';

class HatchingSuccessEndpoint extends Endpoint {
  static const String _defaultSpecies = 'Caretta caretta';

  Future<HatchingSuccessPrediction> predict(
    Session session, {
    required double temperatureCelsius,
    String? species,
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
      final result = await r.predictHatchingSuccess(
        temperatureCelsius: temperatureCelsius,
        species: species ?? _defaultSpecies,
      );
      return HatchingSuccessPrediction(
        temperatureCelsius: result.temperatureCelsius,
        species: result.species,
        hatchingSuccess: result.hatchingSuccess,
      );
    } finally {
      r.close();
    }
  }
}
