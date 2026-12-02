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
