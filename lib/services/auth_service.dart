
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Sign up a new user
  Future<UserCredential> signup(
    String email,
    String password,
  ) async {
    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Login an existing user
  Future<UserCredential> login(
    String email,
    String password,
  ) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Send password reset email
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Get currently logged-in user
  User? get currentUser {
    return _auth.currentUser;
  }

  // Get current user's ID
  String? get currentUserId {
    return _auth.currentUser?.uid;
  }

  // Check login status
  bool get isLoggedIn {
    return _auth.currentUser != null;
  }
}
