class MessageModel {
  String roomId;
  String senderId;
  String text;

  MessageModel({
    required this.roomId,
    required this.senderId,
    required this.text,
  });

  Map<String, dynamic> toJson() {
    return {'roomId': roomId, 'senderId': senderId, 'text': text};
  }

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      roomId: json['roomId'],
      senderId: json['senderId'],
      text: json['text'],
    );
  }
}
