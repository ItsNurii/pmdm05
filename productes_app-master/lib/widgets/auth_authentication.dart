import 'package:firebase_auth/firebase_auth.dart';

class AuthAuthentication {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> registerWithEmaiAndPass(String email, String password) async {
    await _auth.createUserWithEmailAndPassword(
        email: email, password: password);
  }

  Future<User?> signInWithEmailWithPassword(
    String email,
    String password,
  ) async {
    final userCredential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return userCredential.user;
  }
}
