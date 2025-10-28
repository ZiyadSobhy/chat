import 'package:chat/core/services/provider/config_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginService {
  static Future<String> login(String email, String password) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final token = FirebaseAuth.instance.currentUser?.uid;
      ConfigProvider.saveToken(token ?? 'null');
      return "success";

    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          return 'User not found. Please check your email.';
        case 'wrong-password':
          return 'Wrong password. Please try again.';
        case 'invalid-email':
          return 'Invalid email address.';
        case 'user-disabled':
          return 'This account has been disabled.';
        default:
          return 'Authentication failed. Please try again later.';
      }
    } catch (e) {
      return 'Unexpected error: $e';
    }
  }

  static Future<void> logOut() async {
    await FirebaseAuth.instance.signOut();
    await ConfigProvider.saveToken('');
  }
}
