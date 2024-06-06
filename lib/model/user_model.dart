class UserModel {
  final String id;
  final int pk;
  final String? nickname;
  final String phone;
  final String photo;
  final bool isStudent;
  final bool isTeacher;
  final bool isEmployee;

  UserModel({
    required this.id,
    required this.pk,
    this.nickname,
    required this.phone,
    required this.photo,
    required this.isStudent,
    required this.isTeacher,
    required this.isEmployee,
  });

  UserModel copyWith({
    String? id,
    int? pk,
    String? nickname,
    String? phone,
    String? photo,
    bool? isStudent,
    bool? isTeacher,
    bool? isEmployee,
  }) =>
      UserModel(
        id: id ?? this.id,
        pk: pk ?? this.pk,
        nickname: nickname ?? this.nickname,
        phone: phone ?? this.phone,
        photo: photo ?? this.photo,
        isStudent: isStudent ?? this.isStudent,
        isTeacher: isTeacher ?? this.isTeacher,
        isEmployee: isEmployee ?? this.isEmployee,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'id': id,
        'pk': pk,
        'nickname': nickname,
        'phone': phone,
        'photo': photo,
        'isStudent': isStudent,
        'isTeacher': isTeacher,
        'isEmployee': isEmployee,
      };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
        id: map['id'] as String,
        pk: map['pk'] as int,
        nickname: map['nickname'] as String?,
        phone: map['phone'] as String,
        photo: map['photo'] as String,
        isStudent: map['isStudent'] as bool,
        isTeacher: map['isTeacher'] as bool,
        isEmployee: map['isEmployee'] as bool,
      );
}
