class ComputerSkillInfoModel {
  final String id;
  final bool isCertificated;
  final String name;
  final String skill;

  ComputerSkillInfoModel({
    required this.id,
    required this.isCertificated,
    required this.name,
    required this.skill,
  });

  ComputerSkillInfoModel copyWith({
    String? id,
    bool? isCertificated,
    String? name,
    String? skill,
  }) =>
      ComputerSkillInfoModel(
        id: id ?? this.id,
        isCertificated: isCertificated ?? this.isCertificated,
        name: name ?? this.name,
        skill: skill ?? this.skill,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'id': id,
        'isCertificated': isCertificated,
        'name': name,
        'skill': skill,
      };

  factory ComputerSkillInfoModel.fromMap(Map<String, dynamic> map) =>
      ComputerSkillInfoModel(
        id: map['id'] as String,
        isCertificated: map['isCertificated'] as bool,
        name: map['name'] as String,
        skill: map['skill'] as String,
      );
}
