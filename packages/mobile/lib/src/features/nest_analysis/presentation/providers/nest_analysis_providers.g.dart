// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nest_analysis_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(nestAnalysisRepository)
final nestAnalysisRepositoryProvider = NestAnalysisRepositoryProvider._();

final class NestAnalysisRepositoryProvider
    extends
        $FunctionalProvider<
          NestAnalysisRepository,
          NestAnalysisRepository,
          NestAnalysisRepository
        >
    with $Provider<NestAnalysisRepository> {
  NestAnalysisRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nestAnalysisRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nestAnalysisRepositoryHash();

  @$internal
  @override
  $ProviderElement<NestAnalysisRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NestAnalysisRepository create(Ref ref) {
    return nestAnalysisRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NestAnalysisRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NestAnalysisRepository>(value),
    );
  }
}

String _$nestAnalysisRepositoryHash() =>
    r'92de7016d8b74c21d986da112904bbe1cc3fbc5a';

@ProviderFor(NestAnalysisController)
final nestAnalysisControllerProvider = NestAnalysisControllerProvider._();

final class NestAnalysisControllerProvider
    extends
        $NotifierProvider<NestAnalysisController, AsyncValue<NestAnalysis?>> {
  NestAnalysisControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nestAnalysisControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nestAnalysisControllerHash();

  @$internal
  @override
  NestAnalysisController create() => NestAnalysisController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<NestAnalysis?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<NestAnalysis?>>(value),
    );
  }
}

String _$nestAnalysisControllerHash() =>
    r'37214d9bd22ae28a3eaf29d5f5c53b3398ff17e1';

abstract class _$NestAnalysisController
    extends $Notifier<AsyncValue<NestAnalysis?>> {
  AsyncValue<NestAnalysis?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NestAnalysis?>, AsyncValue<NestAnalysis?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NestAnalysis?>, AsyncValue<NestAnalysis?>>,
              AsyncValue<NestAnalysis?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
