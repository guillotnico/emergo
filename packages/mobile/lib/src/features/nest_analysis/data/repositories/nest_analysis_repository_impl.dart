import 'package:core/core.dart';
import 'package:emergo_client/emergo_client.dart' as api;

import '../../domain/entities/nest_analysis.dart';
import '../../domain/entities/nest_reading.dart';
import '../../domain/repositories/nest_analysis_repository.dart';

class NestAnalysisRepositoryImpl implements NestAnalysisRepository {
  const NestAnalysisRepositoryImpl(this._client);

  final api.Client _client;

  @override
  Future<Result<NestAnalysis>> analyze({
    required String nestId,
    required List<NestReading> readings,
    String? species,
    String? rmu,
  }) async {
    try {
      final result = await _client.nests.analyze(
        nestId: nestId,
        readings: readings
            .map(
              (e) => api.NestReading(
                minutesSinceLaying: e.minutesSinceLaying,
                temperatureCelsius: e.temperatureCelsius,
              ),
            )
            .toList(),
        species: species,
        rmu: rmu,
      );
      return Result.success(
        NestAnalysis(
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
        ),
      );
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }
}
