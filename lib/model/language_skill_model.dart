class LanguageSklillModel {
  final String id;
  final String listeningSkill;
  final String mark;
  final String? name;
  final String speakingSkill;
  final String writingSkill;

  LanguageSklillModel({
    required this.id,
    required this.listeningSkill,
    required this.mark,
    required this.name,
    required this.speakingSkill,
    required this.writingSkill,
  });

  LanguageSklillModel copyWith({
    String? id,
    String? listeningSkill,
    String? mark,
    String? name,
    String? speakingSkill,
    String? writingSkill,
  }) =>
      LanguageSklillModel(
        id: id ?? this.id,
        listeningSkill: listeningSkill ?? this.listeningSkill,
        mark: mark ?? this.mark,
        name: name ?? this.name,
        speakingSkill: speakingSkill ?? this.speakingSkill,
        writingSkill: writingSkill ?? this.writingSkill,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'id': id,
        'listeningSkill': listeningSkill,
        'mark': mark,
        'name': name,
        'speakingSkill': speakingSkill,
        'writingSkill': writingSkill,
      };

  factory LanguageSklillModel.fromMap(Map<String, dynamic> map) =>
      LanguageSklillModel(
        id: map['id'] as String,
        listeningSkill: map['listeningSkill'] as String,
        mark: map['mark'] as String,
        name: map['name'] as String?,
        speakingSkill: map['speakingSkill'] as String,
        writingSkill: map['writingSkill'] as String,
      );
}
