class UserDm {
  String id;
  String name;
  String email;
  String phone;
  DateTime time;

  UserDm({
    required this.id,
    required this.email,
    required this.name,
    required this.phone,
    required this.time,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'time': time.toIso8601String(),
    };
  }

  factory UserDm.fromJson(Map<String, dynamic> json) {
    return UserDm(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      time: DateTime.parse(json['time']),
    );
  }
}
