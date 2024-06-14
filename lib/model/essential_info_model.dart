class EssentailInfoModel {
  final String? aboutMe;
  final String? address;
  final String addressStatus;
  final String avatar;
  final String? birthDate;
  final bool driverLicenceA;
  final bool driverLicenceB;
  final bool driverLicenceC;
  final bool driverLicenceD;
  final bool driverLicenceE;
  final bool driverLicenceM;
  final String email;
  final String? firstName;
  final String gender;
  final bool? haveTaxBook;
  final String id;
  final bool? isMarried;
  final String? lastName;
  final String phone;
  final String? phone2;
  final int? salary;
  final String? registerNumber;

  EssentailInfoModel({
    this.aboutMe,
    this.address,
    required this.addressStatus,
    required this.avatar,
    this.birthDate,
    required this.driverLicenceA,
    required this.driverLicenceB,
    required this.driverLicenceC,
    required this.driverLicenceD,
    required this.driverLicenceE,
    required this.driverLicenceM,
    required this.email,
    this.firstName,
    required this.gender,
    this.haveTaxBook,
    required this.id,
    this.isMarried,
    this.lastName,
    required this.phone,
    this.phone2,
    this.salary,
    this.registerNumber,
  });

  EssentailInfoModel copyWith({
    String? aboutMe,
    String? address,
    String? addressStatus,
    String? avatar,
    String? birthDate,
    bool? driverLicenceA,
    bool? driverLicenceB,
    bool? driverLicenceC,
    bool? driverLicenceD,
    bool? driverLicenceE,
    bool? driverLicenceM,
    String? email,
    String? firstName,
    String? gender,
    bool? haveTaxBook,
    String? id,
    bool? isMarried,
    String? lastName,
    String? phone,
    String? phone2,
    int? salary,
    String? registerNumber,
  }) =>
      EssentailInfoModel(
        aboutMe: aboutMe ?? this.aboutMe,
        address: address ?? this.address,
        addressStatus: addressStatus ?? this.addressStatus,
        avatar: avatar ?? this.avatar,
        birthDate: birthDate ?? this.birthDate,
        driverLicenceA: driverLicenceA ?? this.driverLicenceA,
        driverLicenceB: driverLicenceB ?? this.driverLicenceB,
        driverLicenceC: driverLicenceC ?? this.driverLicenceC,
        driverLicenceD: driverLicenceD ?? this.driverLicenceD,
        driverLicenceE: driverLicenceE ?? this.driverLicenceE,
        driverLicenceM: driverLicenceM ?? this.driverLicenceM,
        email: email ?? this.email,
        firstName: firstName ?? this.firstName,
        gender: gender ?? this.gender,
        haveTaxBook: haveTaxBook ?? this.haveTaxBook,
        id: id ?? this.id,
        isMarried: isMarried ?? this.isMarried,
        lastName: lastName ?? this.lastName,
        phone: phone ?? this.phone,
        phone2: phone2 ?? this.phone2,
        salary: salary ?? this.salary,
        registerNumber: registerNumber ?? this.registerNumber,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'aboutMe': aboutMe,
        'address': address,
        'addressStatus': addressStatus,
        'avatar': avatar,
        'birthDate': birthDate,
        'driverLicenceA': driverLicenceA,
        'driverLicenceB': driverLicenceB,
        'driverLicenceC': driverLicenceC,
        'driverLicenceD': driverLicenceD,
        'driverLicenceE': driverLicenceE,
        'driverLicenceM': driverLicenceM,
        'email': email,
        'firstName': firstName,
        'gender': gender,
        'haveTaxBook': haveTaxBook,
        'id': id,
        'isMarried': isMarried,
        'lastName': lastName,
        'phone': phone,
        'phone2': phone2,
        'salary': salary,
        'registerNumber': registerNumber,
      };

  factory EssentailInfoModel.fromMap(Map<String, dynamic> map) =>
      EssentailInfoModel(
        aboutMe: map['aboutMe'] as String?,
        address: map['address'] as String?,
        addressStatus: map['addressStatus'] as String,
        avatar: map['avatar'] as String,
        birthDate: map['birthDate'] as String?,
        driverLicenceA: map['driverLicenceA'] as bool,
        driverLicenceB: map['driverLicenceB'] as bool,
        driverLicenceC: map['driverLicenceC'] as bool,
        driverLicenceD: map['driverLicenceD'] as bool,
        driverLicenceE: map['driverLicenceE'] as bool,
        driverLicenceM: map['driverLicenceM'] as bool,
        email: map['email'] as String,
        firstName: map['firstName'] as String?,
        gender: map['gender'] as String,
        haveTaxBook: map['haveTaxBook'] as bool?,
        id: map['id'] as String,
        isMarried: map['isMarried'] as bool?,
        lastName: map['lastName'] as String?,
        phone: map['phone'] as String,
        phone2: map['phone2'] as String?,
        salary: map['salary'] as int?,
        registerNumber: map['registerNumber'] as String?,
      );
}
