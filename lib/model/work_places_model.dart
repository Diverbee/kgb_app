class WorkPlacesModel {
  final String company;
  final String? doneWork;
  final String id;
  final String joinDate;
  final String? position;
  final String resignationDate;
  final String? resignationReason;
  final int salary;
  WorkPlacesModel({
    required this.company,
    required this.doneWork,
    required this.id,
    required this.joinDate,
    required this.position,
    required this.resignationDate,
    required this.resignationReason,
    required this.salary,
  });

  WorkPlacesModel copyWith({
    String? company,
    String? doneWork,
    String? id,
    String? joinDate,
    String? position,
    String? resignationDate,
    String? resignationReason,
    int? salary,
  }) =>
      WorkPlacesModel(
        company: company ?? this.company,
        doneWork: doneWork ?? this.doneWork,
        id: id ?? this.id,
        joinDate: joinDate ?? this.joinDate,
        position: position ?? this.position,
        resignationDate: resignationDate ?? this.resignationDate,
        resignationReason: resignationReason ?? this.resignationReason,
        salary: salary ?? this.salary,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'company': company,
        'doneWork': doneWork,
        'id': id,
        'joinDate': joinDate,
        'position': position,
        'resignationDate': resignationDate,
        'resignationReason': resignationReason,
        'salary': salary,
      };

  factory WorkPlacesModel.fromMap(Map<String, dynamic> map) => WorkPlacesModel(
        company: map['company'] as String,
        doneWork: map['doneWork'] as String?,
        id: map['id'] as String,
        joinDate: map['joinDate'] as String,
        position: map['position'] as String?,
        resignationDate: map['resignationDate'] as String,
        resignationReason: map['resignationReason'] as String?,
        salary: map['salary'] as int,
      );
}
