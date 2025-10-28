import 'package:chat/core/model/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MessageServices {
  static CollectionReference<MessageModel> getMessageCollection() {
    FirebaseFirestore db = FirebaseFirestore.instance;
    CollectionReference<MessageModel> messageCollection = db
        .collection('messages')
        .withConverter<MessageModel>(
      fromFirestore: (snapshot, options) =>
          MessageModel.fromJson(snapshot.data()!),
      toFirestore: (message, options) => message.toJson(),
    );
    return messageCollection;
  }

  static Future<void> sendMessage(
      String roomId,
      String senderId,
      String text,
      ) async {
    final roomRef = FirebaseFirestore.instance.collection("room").doc(roomId);
    final messageRef = roomRef.collection("messages");

    final timestamp = FieldValue.serverTimestamp();

    await messageRef.add({
      "senderId": senderId,
      "text": text,
      "timestamp": timestamp,
    });

    await roomRef.update({
      "lastMessage": text,
      "lastTimestamp": timestamp,
    });
  }


  static Stream<QuerySnapshot<Map<String, dynamic>>> getMessages(String roomId) {
    return FirebaseFirestore.instance
        .collection('room')
        .doc(roomId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }
  static Future<void> deleteMessage(String roomId, String messageId) async {
    final db = FirebaseFirestore.instance;

    await db
        .collection('room')
        .doc(roomId)
        .collection('messages')
        .doc(messageId)
        .delete();

    final messagesSnapshot = await db
        .collection('room')
        .doc(roomId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(1)
        .get();

    String lastMessage = '';
    Timestamp? lastTimestamp;

    if (messagesSnapshot.docs.isNotEmpty) {
      final lastMsg = messagesSnapshot.docs.first.data();
      lastMessage = lastMsg['text'] ?? '';
      lastTimestamp = lastMsg['timestamp'];
    }

    await db.collection('room').doc(roomId).update({
      'lastMessage': lastMessage,
      'lastTimestamp': lastTimestamp,
    });
  }

  static Future<void> editMessage(
      String roomId, String messageId, String newText) async {
    final db = FirebaseFirestore.instance;

    await db
        .collection('room')
        .doc(roomId)
        .collection('messages')
        .doc(messageId)
        .update({
      'text': newText,
      'edited': true,
      'editedAt': FieldValue.serverTimestamp(),
    });

    final messagesSnapshot = await db
        .collection('room')
        .doc(roomId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(1)
        .get();

    if (messagesSnapshot.docs.isNotEmpty &&
        messagesSnapshot.docs.first.id == messageId) {
      await db.collection('room').doc(roomId).update({
        'lastMessage': newText,
        'lastTimestamp': FieldValue.serverTimestamp(),
      });
    }
  }

}

