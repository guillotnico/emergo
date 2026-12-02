import 'package:core/core.dart';
import 'package:emergo_client/emergo_client.dart' as api;

import '../../domain/entities/season_point.dart';
import '../../domain/entities/season_simulation.dart';
import '../../domain/repositories/season_repository.dart';

class SeasonRepositoryImpl implements SeasonRepository {
  const SeasonRepositoryImpl(this._client);

  final api.Client _client;

  @override
  Future<Result<SeasonSimulation>> simulate({
    required List<SeasonReadingInput> readings,
    String? species,
    String? rmu,
    int? skipHours,
  }) async {
    try {
      final result = await _client.season.simulate(
        readings: readings
            .map(
              (e) => api.SeasonReading(
                minutesFromStart: e.minutesFromStart,
                temperatureCelsius: e.temperatureCelsius,
              ),
            )
            .toList(),
        species: species,
        rmu: rmu,
        skipHours: skipHours,
      );
      return Result.success(
        SeasonSimulation(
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
        ),
      );
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }
}
