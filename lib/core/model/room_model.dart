import 'package:cloud_firestore/cloud_firestore.dart';
class RoomModel {
  final String id;
  final List<String> users;
  final DateTime createdAt;
  final String? lastMessage;
  final DateTime? lastTimestamp;

  RoomModel({
    required this.id,
    required this.users,
    required this.createdAt,
    this.lastMessage,
    this.lastTimestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'users': users,
      'createdAt': createdAt,
      'lastMessage': lastMessage,
      'lastTimestamp': lastTimestamp,
    };
  }

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'],
      users: List<String>.from(json['users']),
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      lastMessage: json['lastMessage'] ?? '',
      lastTimestamp: json['lastTimestamp'] != null
          ? (json['lastTimestamp'] as Timestamp).toDate()
          : null,
    );
  }
}
