class Patient {
  final int? id;
  final String name;
  final int? age;
  final String? gender;
  final String? phone;
  final String? diagnosis;
  final DateTime? createdAt;

  Patient({
    this.id,
    required this.name,
    this.age,
    this.gender,
    this.phone,
    this.diagnosis,
    this.createdAt,
  });

  Patient copyWith({
    int? id,
    String? name,
    int? age,
    String? gender,
    String? phone,
    String? diagnosis,
    DateTime? createdAt,
  }) {
    return Patient(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      diagnosis: diagnosis ?? this.diagnosis,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'age': age,
        'gender': gender,
        'phone': phone,
        'diagnosis': diagnosis,
        'createdAt': createdAt?.toIso8601String(),
      };

  factory Patient.fromMap(Map<String, dynamic> map) => Patient(
        id: map['id'] as int?,
        name: map['name'] as String,
        age: map['age'] as int?,
        gender: map['gender'] as String?,
        phone: map['phone'] as String?,
        diagnosis: map['diagnosis'] as String?,
        createdAt: map['createdAt'] != null
            ? DateTime.parse(map['createdAt'] as String)
            : null,
      );
}
