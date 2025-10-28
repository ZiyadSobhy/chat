

class GroupModel {
  String id;
  String name;
  List<String> members;

  GroupModel({required this.id, required this.name, required this.members});

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'members': members};
  }
  factory GroupModel.fromJson(Map<String, dynamic> json) {
    return GroupModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      members: List<String>.from(json['members'] ?? []),
    );
  }

}
