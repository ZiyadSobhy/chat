import 'package:cloud_firestore/cloud_firestore.dart';

class GroupServices {
  static Future<void> createGroup(
      String name,
      List<String> users,
      String adminId,
      ) async {
    final db = FirebaseFirestore.instance;

    if (!users.contains(adminId)) {
      users.add(adminId);
    }

    final groupRef = db.collection('groups').doc();
    await groupRef.set({
      'id': groupRef.id,
      'name': name,
      'admin': adminId,
      'members': users,
      'createdAt': FieldValue.serverTimestamp(),
    });

    for (var userId in users) {
      await db
          .collection('users')
          .doc(userId)
          .collection('groups')
          .doc(groupRef.id)
          .set({
        'id': groupRef.id,
        'name': name,
        'members': users,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }


  static Stream<QuerySnapshot<Map<String, dynamic>>> getUserGroups(
      String userId) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('groups')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }


  static Future<void> sendMessage(
      String groupId,
      String senderId,
      String text,
      ) async {
    final db = FirebaseFirestore.instance;


    final userSnapshot = await db.collection('users').doc(senderId).get();
    final userData = userSnapshot.data();

    final senderName = userData?['name'] ?? 'Unknown';

    final messageRef = db
        .collection('groups')
        .doc(groupId)
        .collection("messages");

    await messageRef.add({
      "senderId": senderId,
      "senderName": senderName,
      "text": text,
      "timestamp": FieldValue.serverTimestamp(),
    });

    await db.collection('groups').doc(groupId).update({
      "lastMessage": text,
      "lastSender": senderName,
      "lastTimestamp": FieldValue.serverTimestamp(),
    });

    final groupDoc = await db.collection('groups').doc(groupId).get();
    final groupData = groupDoc.data();
    if (groupData != null) {
      final members = List<String>.from(groupData['members'] ?? []);
      for (var userId in members) {
        await db
            .collection('users')
            .doc(userId)
            .collection('groups')
            .doc(groupId)
            .update({
          "lastMessage": text,
          "lastSender": senderName,
          "lastTimestamp": FieldValue.serverTimestamp(),
        });
      }
    }
  }



  static Stream<QuerySnapshot<Map<String, dynamic>>> getMessages(
      String groupId) {
    return FirebaseFirestore.instance
        .collection('groups')
        .doc(groupId)
        .collection('messages')
        .orderBy('timestamp')
        .snapshots();
  }

  static Future<void> addMember(String groupId, String newMemberId) async {
    final db = FirebaseFirestore.instance;

    // 1- حدّث members في الجروب الرئيسي
    final groupRef = db.collection('groups').doc(groupId);
    await groupRef.update({
      'members': FieldValue.arrayUnion([newMemberId])
    });

    // 2- هات بيانات الجروب علشان تضيفها لليوزر الجديد
    final snapshot = await groupRef.get();
    if (!snapshot.exists) return;

    final groupData = snapshot.data()!;
    await db
        .collection('users')
        .doc(newMemberId)
        .collection('groups')
        .doc(groupId)
        .set(groupData);
  }
  static Future<void> editMessage(
      String groupId,
      String messageId,
      String newText,
      ) async {
    final db = FirebaseFirestore.instance;

    await db
        .collection('groups')
        .doc(groupId)
        .collection('messages')
        .doc(messageId)
        .update({
      'text': newText,
      'edited': true,
      'editedAt': FieldValue.serverTimestamp(),
    });

    await db.collection('groups').doc(groupId).update({
      'lastMessage': newText,
      'lastTimestamp': FieldValue.serverTimestamp(),
    });

    final groupDoc = await db.collection('groups').doc(groupId).get();
    final groupData = groupDoc.data();
    if (groupData != null) {
      final members = List<String>.from(groupData['members'] ?? []);
      for (var userId in members) {
        await db
            .collection('users')
            .doc(userId)
            .collection('groups')
            .doc(groupId)
            .update({
          'lastMessage': newText,
          'lastTimestamp': FieldValue.serverTimestamp(),
        });
      }
    }
  }

  static Future<void> deleteMessage(String groupId, String messageId) async {
    final db = FirebaseFirestore.instance;

    await db
        .collection('groups')
        .doc(groupId)
        .collection('messages')
        .doc(messageId)
        .delete();

    final messagesSnapshot = await db
        .collection('groups')
        .doc(groupId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(1)
        .get();

    String lastMessage = '';
    Timestamp? lastTimestamp;

    if (messagesSnapshot.docs.isNotEmpty) {
      final lastMsgData = messagesSnapshot.docs.first.data();
      lastMessage = lastMsgData['text'] ?? '';
      lastTimestamp = lastMsgData['timestamp'];
    }

    await db.collection('groups').doc(groupId).update({
      'lastMessage': lastMessage,
      'lastTimestamp': lastTimestamp,
    });

    final groupDoc = await db.collection('groups').doc(groupId).get();
    final groupData = groupDoc.data();
    if (groupData != null) {
      final members = List<String>.from(groupData['members'] ?? []);
      for (var userId in members) {
        await db
            .collection('users')
            .doc(userId)
            .collection('groups')
            .doc(groupId)
            .update({
          'lastMessage': lastMessage,
          'lastTimestamp': lastTimestamp,
        });
      }
    }
  }







}
