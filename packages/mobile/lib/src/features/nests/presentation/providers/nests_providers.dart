import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/nest.dart';
import '../../domain/repositories/nest_repository.dart';

part 'nests_providers.g.dart';

@Riverpod(keepAlive: true)
NestRepository nestRepository(Ref ref) {
  throw UnimplementedError(
    'Override nestRepository avec une impl concrète (Serverpod client) '
    'dans le ProviderScope au démarrage.',
  );
}

@riverpod
Future<List<Nest>> nests(Ref ref) async {
  final result = await ref.watch(nestRepositoryProvider).listNests();
  return result.when(
    success: (value) => value,
    failure: (f) => throw f,
  );
}

@riverpod
Future<Nest> nestById(Ref ref, String id) async {
  final result = await ref.watch(nestRepositoryProvider).getNest(id);
  return result.when(
    success: (value) => value,
    failure: (f) => throw f,
  );
}
