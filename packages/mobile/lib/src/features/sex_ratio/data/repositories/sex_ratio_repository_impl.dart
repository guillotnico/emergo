import 'package:core/core.dart';
import 'package:emergo_client/emergo_client.dart' as api;

import '../../domain/entities/sex_ratio_pivot.dart';
import '../../domain/entities/sex_ratio_prediction.dart';
import '../../domain/entities/species_info.dart';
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

  @override
  Future<Result<SexRatioPivot>> getPivot({
    required String species,
    required String rmu,
  }) async {
    try {
      final p = await _client.sexRatio.getPivot(species: species, rmu: rmu);
      return Result.success(
        SexRatioPivot(
          species: p.species,
          rmu: p.rmu,
          pivotCelsius: p.pivotCelsius,
          pivotLowCelsius: p.pivotLowCelsius,
          pivotHighCelsius: p.pivotHighCelsius,
          trtCelsius: p.trtCelsius,
          trtLowCelsius: p.trtLowCelsius,
          trtHighCelsius: p.trtHighCelsius,
          slopeS: p.slopeS,
        ),
      );
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<SpeciesWithRmus>>> listSpecies() async {
    try {
      final l = await _client.species.listTsd();
      return Result.success(
        l.species
            .map(
              (s) => SpeciesWithRmus(
                species: s.species,
                rmus: s.rmus
                    .map((r) => RmuInfo(
                          rmu: r.rmu,
                          sampleRows: r.sampleRows,
                          sampleSexed: r.sampleSexed,
                        ))
                    .toList(),
              ),
            )
            .toList(),
      );
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }
}
