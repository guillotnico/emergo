import 'package:emergo_client/emergo_client.dart' show Client;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/sex_ratio_repository_impl.dart';
import '../../domain/entities/sex_ratio_pivot.dart';
import '../../domain/entities/sex_ratio_prediction.dart';
import '../../domain/entities/species_info.dart';
import '../../domain/repositories/sex_ratio_repository.dart';

part 'sex_ratio_providers.g.dart';

@Riverpod(keepAlive: true)
Client apiClient(Ref ref) {
  throw UnimplementedError(
    'Override apiClientProvider dans le ProviderScope de main.dart.',
  );
}

@Riverpod(keepAlive: true)
SexRatioRepository sexRatioRepository(Ref ref) =>
    SexRatioRepositoryImpl(ref.watch(apiClientProvider));

@Riverpod(keepAlive: true)
Future<List<SpeciesWithRmus>> speciesTsd(Ref ref) async {
  final r = await ref.watch(sexRatioRepositoryProvider).listSpecies();
  return r.when(
    success: (v) => v,
    failure: (f) => throw f,
  );
}

@riverpod
Future<SexRatioPivot> sexRatioPivot(
  Ref ref, {
  required String species,
  required String rmu,
}) async {
  final r = await ref.watch(sexRatioRepositoryProvider).getPivot(
        species: species,
        rmu: rmu,
      );
  return r.when(
    success: (v) => v,
    failure: (f) => throw f,
  );
}

@riverpod
class SexRatioController extends _$SexRatioController {
  @override
  AsyncValue<SexRatioPrediction?> build() => const AsyncData(null);

  Future<void> predict({
    required double temperatureCelsius,
    String? species,
    String? rmu,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(sexRatioRepositoryProvider).predict(
          temperatureCelsius: temperatureCelsius,
          species: species,
          rmu: rmu,
        );
    state = result.when(
      success: (value) => AsyncData<SexRatioPrediction?>(value),
      failure: (f) => AsyncError<SexRatioPrediction?>(f, StackTrace.current),
    );
  }
}
