class EducationModel {
  final String endAt;
  final String id;
  final String mark;
  final String occupation;
  final String school;
  final String startAt;
  final EducationDegreeModel degree;

  EducationModel({
    required this.endAt,
    required this.id,
    required this.mark,
    required this.occupation,
    required this.school,
    required this.startAt,
    required this.degree,
  });

  EducationModel copyWith({
    String? endAt,
    String? id,
    String? mark,
    String? occupation,
    String? school,
    String? startAt,
    EducationDegreeModel? degree,
  }) =>
      EducationModel(
        endAt: endAt ?? this.endAt,
        id: id ?? this.id,
        mark: mark ?? this.mark,
        occupation: occupation ?? this.occupation,
        school: school ?? this.school,
        startAt: startAt ?? this.startAt,
        degree: degree ?? this.degree,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'endAt': endAt,
        'id': id,
        'mark': mark,
        'occupation': occupation,
        'school': school,
        'startAt': startAt,
        'degree': degree,
      };

  factory EducationModel.fromMap(Map<String, dynamic> map) => EducationModel(
        endAt: map['endAt'] as String,
        id: map['id'] as String,
        mark: map['mark'] as String,
        occupation: map['occupation'] as String,
        school: map['school'] as String,
        startAt: map['startAt'] as String,
        degree: EducationDegreeModel.fromMap(map['degree']),
      );
}

class EducationDegreeModel {
  final String id;
  final String name;
  EducationDegreeModel({
    required this.id,
    required this.name,
  });
  factory EducationDegreeModel.fromMap(Map<String, dynamic> map) =>
      EducationDegreeModel(
        id: map['id'] as String,
        name: map['name'] as String,
      );
}
