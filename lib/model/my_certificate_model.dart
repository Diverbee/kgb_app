class MyCertificateModel {
  final String certificationEndDate;
  final String certifiedDate;
  final String id;
  final String? name;
  MyCertificateModel({
    required this.certificationEndDate,
    required this.certifiedDate,
    required this.id,
    required this.name,
  });

  MyCertificateModel copyWith({
    String? certificationEndDate,
    String? certifiedDate,
    String? id,
    String? name,
  }) =>
      MyCertificateModel(
        certificationEndDate: certificationEndDate ?? this.certificationEndDate,
        certifiedDate: certifiedDate ?? this.certifiedDate,
        id: id ?? this.id,
        name: name ?? this.name,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'certificationEndDate': certificationEndDate,
        'certifiedDate': certifiedDate,
        'id': id,
        'name': name,
      };

  factory MyCertificateModel.fromMap(Map<String, dynamic> map) =>
      MyCertificateModel(
        certificationEndDate: map['certificationEndDate'] as String,
        certifiedDate: map['certifiedDate'] as String,
        id: map['id'] as String,
        name: map['name'] as String?,
      );
}
