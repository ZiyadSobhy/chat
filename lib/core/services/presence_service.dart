import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class PresenceService {
  static FirebaseAuth auth = FirebaseAuth.instance;
  static DatabaseReference database = FirebaseDatabase.instance.ref();

  static void setUserOnline() {
    final user = auth.currentUser;
    if (user == null) return;
    database.child('users/${user.uid}').update({
      'status': 'online',
      'lastSeen': DateTime.now().toIso8601String(),
    });
  }

  static void setUserOffline() {
    final user = auth.currentUser;
    if (user == null) return;
    database.child('users/${user.uid}').update({
      'status': 'offline',
      'lastSeen': DateTime.now().toIso8601String(),
    });
  }

 static void initPresence() {
    final user = auth.currentUser;
    if (user == null) return;

    final userRef = database.child("users/${user.uid}/status");

    userRef.onDisconnect().set('offline');
    setUserOnline();
  }
 static Stream<Map<String, dynamic>?> getUserStatus(String userId) {
    final ref = FirebaseDatabase.instance.ref("users/$userId");
    return ref.onValue.map((event) {
      final data = event.snapshot.value;
      if (data == null) return null;
      return Map<String, dynamic>.from(data as Map);
    });
  }

}
