class CourseEnrollmentModel {
  final String certificate;
  final String endAt;
  final String id;
  final String organization;
  final String startAt;
  final String subject;
  CourseEnrollmentModel({
    required this.certificate,
    required this.endAt,
    required this.id,
    required this.organization,
    required this.startAt,
    required this.subject,
  });

  CourseEnrollmentModel copyWith({
    String? certificate,
    String? endAt,
    String? id,
    String? organization,
    String? startAt,
    String? subject,
  }) =>
      CourseEnrollmentModel(
        certificate: certificate ?? this.certificate,
        endAt: endAt ?? this.endAt,
        id: id ?? this.id,
        organization: organization ?? this.organization,
        startAt: startAt ?? this.startAt,
        subject: subject ?? this.subject,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'certificate': certificate,
        'endAt': endAt,
        'id': id,
        'organization': organization,
        'startAt': startAt,
        'subject': subject,
      };

  factory CourseEnrollmentModel.fromMap(Map<String, dynamic> map) =>
      CourseEnrollmentModel(
        certificate: map['certificate'] as String,
        endAt: map['endAt'] as String,
        id: map['id'] as String,
        organization: map['organization'] as String,
        startAt: map['startAt'] as String,
        subject: map['subject'] as String,
      );
}
