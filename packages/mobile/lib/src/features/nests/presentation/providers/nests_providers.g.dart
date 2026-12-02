// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nests_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(nestRepository)
final nestRepositoryProvider = NestRepositoryProvider._();

final class NestRepositoryProvider
    extends $FunctionalProvider<NestRepository, NestRepository, NestRepository>
    with $Provider<NestRepository> {
  NestRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nestRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nestRepositoryHash();

  @$internal
  @override
  $ProviderElement<NestRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NestRepository create(Ref ref) {
    return nestRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NestRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NestRepository>(value),
    );
  }
}

String _$nestRepositoryHash() => r'337751f21dbaab17e735c7e0ab5466be567cf873';

@ProviderFor(nests)
final nestsProvider = NestsProvider._();

final class NestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Nest>>,
          List<Nest>,
          FutureOr<List<Nest>>
        >
    with $FutureModifier<List<Nest>>, $FutureProvider<List<Nest>> {
  NestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nestsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nestsHash();

  @$internal
  @override
  $FutureProviderElement<List<Nest>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Nest>> create(Ref ref) {
    return nests(ref);
  }
}

String _$nestsHash() => r'e6f0266a03506f42947ebf65afcb0fa30aa6a93c';

@ProviderFor(nestById)
final nestByIdProvider = NestByIdFamily._();

final class NestByIdProvider
    extends $FunctionalProvider<AsyncValue<Nest>, Nest, FutureOr<Nest>>
    with $FutureModifier<Nest>, $FutureProvider<Nest> {
  NestByIdProvider._({
    required NestByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'nestByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$nestByIdHash();

  @override
  String toString() {
    return r'nestByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Nest> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Nest> create(Ref ref) {
    final argument = this.argument as String;
    return nestById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is NestByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$nestByIdHash() => r'17439f66e5f0994ffbe87ab6f2df7cdb8eddf4aa';

final class NestByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Nest>, String> {
  NestByIdFamily._()
    : super(
        retry: null,
        name: r'nestByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  NestByIdProvider call(String id) =>
      NestByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'nestByIdProvider';
}
