import 'package:firebase_auth/firebase_auth.dart';

class ForgetPasswordServices{

 static FirebaseAuth auth =FirebaseAuth.instance;
 static Future<void> forgotPassword({required String email}) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {

      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }




}