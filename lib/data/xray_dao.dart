import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:file_picker/file_picker.dart';
import 'package:clinic_manager/data/db.dart';
import 'package:clinic_manager/models/xray.dart';

class XRayDao {
  final _db = AppDatabase.instance.db;

  Future<List<XRay>> forPatient(int patientId) async {
    final rows = await _db.query(
      'xrays',
      where: 'patient_id = ?',
      whereArgs: [patientId],
      orderBy: 'id DESC',
    );
    return rows.map(XRay.fromMap).toList();
  }

  Future<int> delete(int id) async {
    // Also delete the file from disk
    final rows = await _db.query('xrays', where: 'id = ?', whereArgs: [id], limit: 1);
    if (rows.isNotEmpty) {
      final x = XRay.fromMap(rows.first);
      final file = File(x.filePath);
      if (await file.exists()) {
        await file.delete();
      }
    }
    return await _db.delete('xrays', where: 'id = ?', whereArgs: [id]);
  }

  /// Pick an image file, copy it under the app xrays folder, and save DB row.
  Future<XRay?> addFromPicker(int patientId) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: false,
    );
    if (result == null || result.files.isEmpty) return null;

    final pickedPath = result.files.single.path;
    if (pickedPath == null) return null;

    final xraysDir = AppDatabase.instance.xraysDir;
    final destName = AppDatabase.instance.uniqueFileName(pickedPath);
    final destPath = p.join(xraysDir, destName);

    final src = File(pickedPath);
    await src.copy(destPath);

    final x = XRay(patientId: patientId, filePath: destPath, takenAt: DateTime.now().toIso8601String());
    final id = await _db.insert('xrays', x.toMap()..remove('id'));
    return XRay(id: id, patientId: x.patientId, filePath: x.filePath, takenAt: x.takenAt);
  }
}
