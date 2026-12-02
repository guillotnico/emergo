import 'package:core/core.dart';

import '../entities/season_simulation.dart';

class SeasonReadingInput {
  const SeasonReadingInput({
    required this.minutesFromStart,
    required this.temperatureCelsius,
  });

  final int minutesFromStart;
  final double temperatureCelsius;
}

abstract interface class SeasonRepository {
  Future<Result<SeasonSimulation>> simulate({
    required List<SeasonReadingInput> readings,
    String? species,
    String? rmu,
    int? skipHours,
  });
}
