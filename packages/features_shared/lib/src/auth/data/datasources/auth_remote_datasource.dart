import '../models/user_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<UserModel> signIn({required String email, required String password});

  Future<void> signOut();

  Stream<UserModel?> watchCurrentUser();
}
