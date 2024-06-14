class ActivityRewardModel {
  final String? description;
  final String id;
  final String? name;
  final String? time;
  ActivityRewardModel({
    required this.description,
    required this.id,
    required this.name,
    required this.time,
  });

  ActivityRewardModel copyWith({
    String? description,
    String? id,
    String? name,
    String? time,
  }) =>
      ActivityRewardModel(
        description: description ?? this.description,
        id: id ?? this.id,
        name: name ?? this.name,
        time: time ?? this.time,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'description': description,
        'id': id,
        'name': name,
        'time': time,
      };

  factory ActivityRewardModel.fromMap(Map<String, dynamic> map) =>
      ActivityRewardModel(
        description: map['description'] as String?,
        id: map['id'] as String,
        name: map['name'] as String?,
        time: map['time'] as String?,
      );
}
