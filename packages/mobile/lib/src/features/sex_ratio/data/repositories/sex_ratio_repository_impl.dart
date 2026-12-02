import 'package:core/core.dart';
import 'package:emergo_client/emergo_client.dart' as api;

import '../../domain/entities/sex_ratio_prediction.dart';
import '../../domain/repositories/sex_ratio_repository.dart';

class SexRatioRepositoryImpl implements SexRatioRepository {
  const SexRatioRepositoryImpl(this._client);

  final api.Client _client;

  @override
  Future<Result<SexRatioPrediction>> predict({
    required double temperatureCelsius,
    String? species,
    String? rmu,
  }) async {
    try {
      final r = await _client.sexRatio.predict(
        temperatureCelsius: temperatureCelsius,
        species: species,
        rmu: rmu,
      );
      return Result.success(
        SexRatioPrediction(
          temperatureCelsius: r.temperatureCelsius,
          species: r.species,
          rmu: r.rmu,
          maleFrequency: r.maleFrequency,
          maleFrequencyLow: r.maleFrequencyLow,
          maleFrequencyHigh: r.maleFrequencyHigh,
        ),
      );
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }
}
