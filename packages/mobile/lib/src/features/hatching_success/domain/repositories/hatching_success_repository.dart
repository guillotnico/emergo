import 'package:core/core.dart';

import '../entities/hatching_success_prediction.dart';

abstract interface class HatchingSuccessRepository {
  Future<Result<HatchingSuccessPrediction>> predict({
    required double temperatureCelsius,
    String? species,
  });
}
