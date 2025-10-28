import 'dart:developer';

import 'package:chat/core/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseServices {
  static Future<String> login(String email, String password) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return "success";
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'User Not Found';
      } else if (e.code == 'wrong-password') {
        return 'Wrong Password';
      } else {
        return ("FirebaseAuth error: ${e.message}");
      }
    } catch (e) {
      return ('Unexpected error: $e');
    }
  }

  static Future<String?> register(
    String userName,
    String email,
    String password,
  ) async {
    try {
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await credential.user?.updateDisplayName(userName);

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

  static CollectionReference<UserDm> getUserCollection() {
    FirebaseFirestore db = FirebaseFirestore.instance;
    CollectionReference<UserDm> collectionUsers = db
        .collection('users')
        .withConverter<UserDm>(
          fromFirestore: (snapshot, options) =>
              UserDm.fromJson(snapshot.data()!),
          toFirestore: (user, options) => user.toJson(),
        );
    return collectionUsers;
  }

 static  Future<void> addUser(UserDm user) async {
    CollectionReference<UserDm> collectionUsers = getUserCollection();
    DocumentReference<UserDm> userDocument = collectionUsers.doc(user.id);
    await userDocument.set(user);
  }
  static Stream<QuerySnapshot<UserDm>>  getUsers(){
    CollectionReference<UserDm> collectionUsers = getUserCollection();
    final currentUser = FirebaseAuth.instance.currentUser;
    log('$currentUser');

    if (currentUser == null) {
      return const Stream.empty();
    }

    Stream<QuerySnapshot<UserDm>> snapshots=  collectionUsers.where('id',isNotEqualTo: currentUser.uid).snapshots();
    return snapshots;

  }
  static String? getCurrentUserName() {
    final user = FirebaseAuth.instance.currentUser;
    return user?.displayName;
}



}
