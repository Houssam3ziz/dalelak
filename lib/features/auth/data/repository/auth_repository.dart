import '../model/user_model.dart';

abstract class AuthRepository {
  Stream<UserModel?> get authStateChanges;
  Future<void> signInWithGoogle();
  Future<void> signInWithEmailAndPassword(String email, String password);
  Future<void> signUpWithEmailAndPassword(
    String email,
    String password, {
    String? firstName,
    String? lastName,
    String? phone,
    String? address,
  });
  Future<void> signOut();
}
