import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/sign_out_usecase.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  throw UnimplementedError(
    'Override authRepository dans le ProviderScope de chaque app '
    '(mobile ou dashboard) avec une implémentation concrète.',
  );
}

@riverpod
SignInUseCase signInUseCase(Ref ref) =>
    SignInUseCase(ref.watch(authRepositoryProvider));

@riverpod
SignOutUseCase signOutUseCase(Ref ref) =>
    SignOutUseCase(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
Stream<User?> currentUser(Ref ref) =>
    ref.watch(authRepositoryProvider).watchCurrentUser();

@riverpod
class SignInController extends _$SignInController {
  @override
  AsyncValue<User?> build() => const AsyncData(null);

  Future<void> submit({required String email, required String password}) async {
    state = const AsyncLoading();
    final result = await ref.read(signInUseCaseProvider).call(
          email: email,
          password: password,
        );
    state = result.when(
      success: (user) => AsyncData<User?>(user),
      failure: (f) => AsyncError<User?>(f, StackTrace.current),
    );
  }
}
