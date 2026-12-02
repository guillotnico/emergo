// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'season_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(seasonRepository)
final seasonRepositoryProvider = SeasonRepositoryProvider._();

final class SeasonRepositoryProvider
    extends
        $FunctionalProvider<
          SeasonRepository,
          SeasonRepository,
          SeasonRepository
        >
    with $Provider<SeasonRepository> {
  SeasonRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'seasonRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$seasonRepositoryHash();

  @$internal
  @override
  $ProviderElement<SeasonRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SeasonRepository create(Ref ref) {
    return seasonRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SeasonRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SeasonRepository>(value),
    );
  }
}

String _$seasonRepositoryHash() => r'37c2980ad0618e18b8e3246036eed446278511df';

@ProviderFor(SeasonController)
final seasonControllerProvider = SeasonControllerProvider._();

final class SeasonControllerProvider
    extends $NotifierProvider<SeasonController, AsyncValue<SeasonSimulation?>> {
  SeasonControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'seasonControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$seasonControllerHash();

  @$internal
  @override
  SeasonController create() => SeasonController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<SeasonSimulation?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<SeasonSimulation?>>(
        value,
      ),
    );
  }
}

String _$seasonControllerHash() => r'b60e410ba8b4ab4a48b7aca02657f68efb4705f3';

abstract class _$SeasonController
    extends $Notifier<AsyncValue<SeasonSimulation?>> {
  AsyncValue<SeasonSimulation?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<SeasonSimulation?>,
              AsyncValue<SeasonSimulation?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<SeasonSimulation?>,
                AsyncValue<SeasonSimulation?>
              >,
              AsyncValue<SeasonSimulation?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
