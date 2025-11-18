import '../models/user.dart';

/// Abstract authentication repository
/// In Phase 2/3, implement with Firebase Auth
abstract class AuthRepository {
  Future<User?> getCurrentUser();
  Future<User> signInWithEmail(String email, String password);
  Future<User> signUpWithEmail(String email, String password, String name);
  Future<void> signOut();
  Future<User> continueAsGuest();
}
