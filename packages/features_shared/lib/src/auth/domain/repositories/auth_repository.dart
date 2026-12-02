import 'package:core/core.dart';

import '../entities/user.dart';

abstract interface class AuthRepository {
  Future<Result<User>> signIn({required String email, required String password});

  Future<Result<void>> signOut();

  Stream<User?> watchCurrentUser();
}
