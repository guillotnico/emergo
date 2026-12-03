// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'datalogger_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dataloggerRepository)
final dataloggerRepositoryProvider = DataloggerRepositoryProvider._();

final class DataloggerRepositoryProvider
    extends
        $FunctionalProvider<
          DataloggerRepository,
          DataloggerRepository,
          DataloggerRepository
        >
    with $Provider<DataloggerRepository> {
  DataloggerRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dataloggerRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dataloggerRepositoryHash();

  @$internal
  @override
  $ProviderElement<DataloggerRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DataloggerRepository create(Ref ref) {
    return dataloggerRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DataloggerRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DataloggerRepository>(value),
    );
  }
}

String _$dataloggerRepositoryHash() =>
    r'78500ca9de182b90709ffc00ba727c6182262f0d';

@ProviderFor(UncertaintyController)
final uncertaintyControllerProvider = UncertaintyControllerProvider._();

final class UncertaintyControllerProvider
    extends
        $NotifierProvider<
          UncertaintyController,
          AsyncValue<DataloggerUncertainty?>
        > {
  UncertaintyControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uncertaintyControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uncertaintyControllerHash();

  @$internal
  @override
  UncertaintyController create() => UncertaintyController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<DataloggerUncertainty?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<DataloggerUncertainty?>>(
        value,
      ),
    );
  }
}

String _$uncertaintyControllerHash() =>
    r'64ccda3cad522dc114667776276506854b4ef97d';

abstract class _$UncertaintyController
    extends $Notifier<AsyncValue<DataloggerUncertainty?>> {
  AsyncValue<DataloggerUncertainty?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<DataloggerUncertainty?>,
              AsyncValue<DataloggerUncertainty?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<DataloggerUncertainty?>,
                AsyncValue<DataloggerUncertainty?>
              >,
              AsyncValue<DataloggerUncertainty?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(CalibrationController)
final calibrationControllerProvider = CalibrationControllerProvider._();

final class CalibrationControllerProvider
    extends
        $NotifierProvider<
          CalibrationController,
          AsyncValue<DataloggerCalibration?>
        > {
  CalibrationControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calibrationControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calibrationControllerHash();

  @$internal
  @override
  CalibrationController create() => CalibrationController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<DataloggerCalibration?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<DataloggerCalibration?>>(
        value,
      ),
    );
  }
}

String _$calibrationControllerHash() =>
    r'fe213341842d4661ce8d25dda0aa3c112b927d53';

abstract class _$CalibrationController
    extends $Notifier<AsyncValue<DataloggerCalibration?>> {
  AsyncValue<DataloggerCalibration?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<DataloggerCalibration?>,
              AsyncValue<DataloggerCalibration?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<DataloggerCalibration?>,
                AsyncValue<DataloggerCalibration?>
              >,
              AsyncValue<DataloggerCalibration?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(MovementController)
final movementControllerProvider = MovementControllerProvider._();

final class MovementControllerProvider
    extends
        $NotifierProvider<MovementController, AsyncValue<MovementAnalysis?>> {
  MovementControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'movementControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$movementControllerHash();

  @$internal
  @override
  MovementController create() => MovementController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<MovementAnalysis?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<MovementAnalysis?>>(
        value,
      ),
    );
  }
}

String _$movementControllerHash() =>
    r'b4ffa7eafb7d75c782a3d272a01565ffa7354353';

abstract class _$MovementController
    extends $Notifier<AsyncValue<MovementAnalysis?>> {
  AsyncValue<MovementAnalysis?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<MovementAnalysis?>,
              AsyncValue<MovementAnalysis?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<MovementAnalysis?>,
                AsyncValue<MovementAnalysis?>
              >,
              AsyncValue<MovementAnalysis?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
