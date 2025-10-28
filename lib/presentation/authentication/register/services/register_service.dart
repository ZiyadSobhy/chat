import 'package:chat/core/model/user_model.dart';
import 'package:chat/core/services/fire_base.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterService {
  static Future<String?> register({
    required String userName,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      await credential.user?.updateDisplayName(userName);
      UserDm newUser = UserDm(
        id: credential.user!.uid,
        email: email,
        name: userName,
        phone: '011419353',
        time: DateTime.now(),
      );

      await FirebaseServices.addUser(newUser);
/*

The-email-address-is already in use by another account
 */
      return "success";
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        return 'The account already exists for that email.';
      } else if (e.code == 'invalid-email') {
        return 'The email address is not valid.';
      } else {
        return 'Something went wrong: ${e.message}';
      }
    } catch (e) {
      return 'Error: $e';
    }
  }
}
