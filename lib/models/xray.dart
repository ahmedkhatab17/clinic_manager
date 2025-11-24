class XRay {
  final int? id;
  final int patientId;
  final String filePath;
  final String? takenAt;

  XRay({
    this.id,
    required this.patientId,
    required this.filePath,
    this.takenAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'patient_id': patientId,
        'file_path': filePath,
        'taken_at': takenAt,
      };

  factory XRay.fromMap(Map<String, dynamic> map) => XRay(
        id: map['id'] as int?,
        patientId: map['patient_id'] as int,
        filePath: map['file_path'] as String,
        takenAt: map['taken_at'] as String?,
      );
}
