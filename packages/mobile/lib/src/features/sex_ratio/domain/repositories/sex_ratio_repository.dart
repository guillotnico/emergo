import 'package:core/core.dart';

import '../entities/sex_ratio_prediction.dart';

abstract interface class SexRatioRepository {
  Future<Result<SexRatioPrediction>> predict({
    required double temperatureCelsius,
    String? species,
    String? rmu,
  });
}
