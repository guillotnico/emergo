// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hatching_success_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(hatchingSuccessRepository)
final hatchingSuccessRepositoryProvider = HatchingSuccessRepositoryProvider._();

final class HatchingSuccessRepositoryProvider
    extends
        $FunctionalProvider<
          HatchingSuccessRepository,
          HatchingSuccessRepository,
          HatchingSuccessRepository
        >
    with $Provider<HatchingSuccessRepository> {
  HatchingSuccessRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hatchingSuccessRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hatchingSuccessRepositoryHash();

  @$internal
  @override
  $ProviderElement<HatchingSuccessRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HatchingSuccessRepository create(Ref ref) {
    return hatchingSuccessRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HatchingSuccessRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HatchingSuccessRepository>(value),
    );
  }
}

String _$hatchingSuccessRepositoryHash() =>
    r'6f77bac7556e419069d5fff0f83cc9e8129a1915';

@ProviderFor(HatchingSuccessController)
final hatchingSuccessControllerProvider = HatchingSuccessControllerProvider._();

final class HatchingSuccessControllerProvider
    extends
        $NotifierProvider<
          HatchingSuccessController,
          AsyncValue<HatchingSuccessPrediction?>
        > {
  HatchingSuccessControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hatchingSuccessControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hatchingSuccessControllerHash();

  @$internal
  @override
  HatchingSuccessController create() => HatchingSuccessController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<HatchingSuccessPrediction?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<AsyncValue<HatchingSuccessPrediction?>>(value),
    );
  }
}

String _$hatchingSuccessControllerHash() =>
    r'f00956f5fbdb2344eafd0c0f4b6a7ce6f6ba1051';

abstract class _$HatchingSuccessController
    extends $Notifier<AsyncValue<HatchingSuccessPrediction?>> {
  AsyncValue<HatchingSuccessPrediction?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<HatchingSuccessPrediction?>,
              AsyncValue<HatchingSuccessPrediction?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<HatchingSuccessPrediction?>,
                AsyncValue<HatchingSuccessPrediction?>
              >,
              AsyncValue<HatchingSuccessPrediction?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
