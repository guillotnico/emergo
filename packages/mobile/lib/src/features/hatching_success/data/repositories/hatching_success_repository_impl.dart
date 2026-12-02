import 'package:core/core.dart';
import 'package:emergo_client/emergo_client.dart' as api;

import '../../domain/entities/hatching_success_prediction.dart';
import '../../domain/repositories/hatching_success_repository.dart';

class HatchingSuccessRepositoryImpl implements HatchingSuccessRepository {
  const HatchingSuccessRepositoryImpl(this._client);

  final api.Client _client;

  @override
  Future<Result<HatchingSuccessPrediction>> predict({
    required double temperatureCelsius,
    String? species,
  }) async {
    try {
      final r = await _client.hatchingSuccess.predict(
        temperatureCelsius: temperatureCelsius,
        species: species,
      );
      return Result.success(
        HatchingSuccessPrediction(
          temperatureCelsius: r.temperatureCelsius,
          species: r.species,
          hatchingSuccess: r.hatchingSuccess,
        ),
      );
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }
}
