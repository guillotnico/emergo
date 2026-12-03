// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sex_ratio_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(apiClient)
final apiClientProvider = ApiClientProvider._();

final class ApiClientProvider
    extends $FunctionalProvider<Client, Client, Client>
    with $Provider<Client> {
  ApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiClientHash();

  @$internal
  @override
  $ProviderElement<Client> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Client create(Ref ref) {
    return apiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Client value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Client>(value),
    );
  }
}

String _$apiClientHash() => r'e3c7c601730e82781122b6ab1db79f0f87a576a6';

@ProviderFor(sexRatioRepository)
final sexRatioRepositoryProvider = SexRatioRepositoryProvider._();

final class SexRatioRepositoryProvider
    extends
        $FunctionalProvider<
          SexRatioRepository,
          SexRatioRepository,
          SexRatioRepository
        >
    with $Provider<SexRatioRepository> {
  SexRatioRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sexRatioRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sexRatioRepositoryHash();

  @$internal
  @override
  $ProviderElement<SexRatioRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SexRatioRepository create(Ref ref) {
    return sexRatioRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SexRatioRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SexRatioRepository>(value),
    );
  }
}

String _$sexRatioRepositoryHash() =>
    r'983784c99978193a72f3fad973dcddbe2048cc2d';

@ProviderFor(speciesTsd)
final speciesTsdProvider = SpeciesTsdProvider._();

final class SpeciesTsdProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SpeciesWithRmus>>,
          List<SpeciesWithRmus>,
          FutureOr<List<SpeciesWithRmus>>
        >
    with
        $FutureModifier<List<SpeciesWithRmus>>,
        $FutureProvider<List<SpeciesWithRmus>> {
  SpeciesTsdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'speciesTsdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$speciesTsdHash();

  @$internal
  @override
  $FutureProviderElement<List<SpeciesWithRmus>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SpeciesWithRmus>> create(Ref ref) {
    return speciesTsd(ref);
  }
}

String _$speciesTsdHash() => r'03713bc172844d0e03969e763b96a6b70ea4c125';

@ProviderFor(sexRatioPivot)
final sexRatioPivotProvider = SexRatioPivotFamily._();

final class SexRatioPivotProvider
    extends
        $FunctionalProvider<
          AsyncValue<SexRatioPivot>,
          SexRatioPivot,
          FutureOr<SexRatioPivot>
        >
    with $FutureModifier<SexRatioPivot>, $FutureProvider<SexRatioPivot> {
  SexRatioPivotProvider._({
    required SexRatioPivotFamily super.from,
    required ({String species, String rmu}) super.argument,
  }) : super(
         retry: null,
         name: r'sexRatioPivotProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sexRatioPivotHash();

  @override
  String toString() {
    return r'sexRatioPivotProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<SexRatioPivot> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SexRatioPivot> create(Ref ref) {
    final argument = this.argument as ({String species, String rmu});
    return sexRatioPivot(ref, species: argument.species, rmu: argument.rmu);
  }

  @override
  bool operator ==(Object other) {
    return other is SexRatioPivotProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sexRatioPivotHash() => r'fc8b6e9db51e09db9d2d2e2924ddbc2d986303f4';

final class SexRatioPivotFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<SexRatioPivot>,
          ({String species, String rmu})
        > {
  SexRatioPivotFamily._()
    : super(
        retry: null,
        name: r'sexRatioPivotProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SexRatioPivotProvider call({required String species, required String rmu}) =>
      SexRatioPivotProvider._(
        argument: (species: species, rmu: rmu),
        from: this,
      );

  @override
  String toString() => r'sexRatioPivotProvider';
}

@ProviderFor(SexRatioController)
final sexRatioControllerProvider = SexRatioControllerProvider._();

final class SexRatioControllerProvider
    extends
        $NotifierProvider<SexRatioController, AsyncValue<SexRatioPrediction?>> {
  SexRatioControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sexRatioControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sexRatioControllerHash();

  @$internal
  @override
  SexRatioController create() => SexRatioController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<SexRatioPrediction?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<SexRatioPrediction?>>(
        value,
      ),
    );
  }
}

String _$sexRatioControllerHash() =>
    r'cc3b8c3cc04bfba0a64fb244e12a9ea127116155';

abstract class _$SexRatioController
    extends $Notifier<AsyncValue<SexRatioPrediction?>> {
  AsyncValue<SexRatioPrediction?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<SexRatioPrediction?>,
              AsyncValue<SexRatioPrediction?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<SexRatioPrediction?>,
                AsyncValue<SexRatioPrediction?>
              >,
              AsyncValue<SexRatioPrediction?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
