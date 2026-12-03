import 'package:core/core.dart';

import '../entities/sex_ratio_pivot.dart';
import '../entities/sex_ratio_prediction.dart';
import '../entities/species_info.dart';

abstract interface class SexRatioRepository {
  Future<Result<SexRatioPrediction>> predict({
    required double temperatureCelsius,
    String? species,
    String? rmu,
  });

  Future<Result<SexRatioPivot>> getPivot({
    required String species,
    required String rmu,
  });

  Future<Result<List<SpeciesWithRmus>>> listSpecies();
}
