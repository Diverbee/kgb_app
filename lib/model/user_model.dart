class UserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String avatar;
  final String email;
  final String phone;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.avatar,
    required this.email,
    required this.phone,
  });

  UserModel copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? avatar,
    String? email,
    String? phone,
  }) =>
      UserModel(
        id: id ?? this.id,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        avatar: avatar ?? this.avatar,
        phone: phone ?? this.phone,
        email: email ?? this.email,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'id': id,
        'firstName': firstName,
        'lastName': lastName,
        'avatar': avatar,
        'phone': phone,
        'email': email,
      };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
        id: map['id'] as String,
        phone: map['phone'] as String,
        firstName: map['firstName'] as String,
        lastName: map['lastName'] as String,
        avatar: map['avatar'] as String,
        email: map['email'] as String,
      );
}
