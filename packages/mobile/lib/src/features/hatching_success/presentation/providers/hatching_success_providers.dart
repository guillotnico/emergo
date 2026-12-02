import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../sex_ratio/presentation/providers/sex_ratio_providers.dart';
import '../../data/repositories/hatching_success_repository_impl.dart';
import '../../domain/entities/hatching_success_prediction.dart';
import '../../domain/repositories/hatching_success_repository.dart';

part 'hatching_success_providers.g.dart';

@Riverpod(keepAlive: true)
HatchingSuccessRepository hatchingSuccessRepository(Ref ref) =>
    HatchingSuccessRepositoryImpl(ref.watch(apiClientProvider));

@riverpod
class HatchingSuccessController extends _$HatchingSuccessController {
  @override
  AsyncValue<HatchingSuccessPrediction?> build() => const AsyncData(null);

  Future<void> predict({
    required double temperatureCelsius,
    String? species,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(hatchingSuccessRepositoryProvider).predict(
          temperatureCelsius: temperatureCelsius,
          species: species,
        );
    state = result.when(
      success: (value) => AsyncData<HatchingSuccessPrediction?>(value),
      failure: (f) =>
          AsyncError<HatchingSuccessPrediction?>(f, StackTrace.current),
    );
  }
}
