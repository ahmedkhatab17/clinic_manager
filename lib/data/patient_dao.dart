import 'package:clinic_manager/data/db.dart';
import 'package:clinic_manager/models/patient.dart';

class PatientDao {
  final _db = AppDatabase.instance.db;

  Future<int> insert(Patient p) async {
    final patientToInsert = (p.createdAt == null)
        ? p.copyWith(createdAt: DateTime.now())
        : p;
    if (patientToInsert.id != null) {
      throw ArgumentError('Patient id should be null for insert');
    }
    return await _db.insert('patients', patientToInsert.toMap()..remove('id'));
  }

  Future<int> update(Patient p) async {
    if (p.id == null) throw ArgumentError('Patient id is null for update');
    return await _db.update(
      'patients',
      p.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [p.id],
    );
  }

  Future<int> delete(int id) async {
    return await _db.delete('patients', where: 'id = ?', whereArgs: [id]);
  }

  Future<Patient?> getById(int id) async {
    final rows = await _db.query(
      'patients',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return Patient.fromMap(rows.first);
  }

  Future<List<Patient>> search(
    String? query, {
    String orderBy = 'name COLLATE NOCASE',
  }) async {
    if (query == null || query.trim().isEmpty) {
      final rows = await _db.query('patients', orderBy: orderBy);
      return rows.map(Patient.fromMap).toList();
    }
    final rows = await _db.query(
      'patients',
      where:
          'name LIKE ? OR phone LIKE ? OR strftime("%Y-%m-%d", createdAt) LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
      orderBy: orderBy,
    );
    return rows.map(Patient.fromMap).toList();
  }

  Future<List<Patient>> getAll({String orderBy = 'name COLLATE NOCASE'}) async {
    final rows = await _db.query('patients', orderBy: orderBy);
    return rows.map(Patient.fromMap).toList();
  }
}
