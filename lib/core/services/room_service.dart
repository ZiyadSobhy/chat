import 'package:chat/core/model/room_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RoomService {

  static CollectionReference<RoomModel> getCollectionRoom() {
    FirebaseFirestore db = FirebaseFirestore.instance;
    CollectionReference<RoomModel> collectionRoom = db
        .collection('room')
        .withConverter<RoomModel>(
      fromFirestore: (snapshot, options) =>
          RoomModel.fromJson(snapshot.data()!),
      toFirestore: (room, options) => room.toJson(),
    );
    return collectionRoom;
  }
  static Future<String> openRoom(String currentUserId, String otherUserId) async {
    List<String> ids = [currentUserId, otherUserId];
    ids.sort();
    String roomId = ids.join("_");

    CollectionReference<RoomModel> roomCollection = getCollectionRoom();
    DocumentReference<RoomModel> documentSnapshot = roomCollection.doc(roomId);
    DocumentSnapshot<RoomModel> snapshot = await documentSnapshot.get();

    if (!snapshot.exists) {
      RoomModel newRoom = RoomModel(
        id: roomId,
        users: ids,
        createdAt: DateTime.now(),
        lastMessage: '',
        lastTimestamp: DateTime.now(),
      );

      await documentSnapshot.set(newRoom);
    }

    return roomId;
  }

  static String getRoomId(String currentUserId, String otherUserId) {
    List<String> ids = [currentUserId, otherUserId];
    ids.sort();
    return ids.join("_");
  }
}
