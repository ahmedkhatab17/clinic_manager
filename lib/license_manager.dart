import 'dart:io';
import 'dart:convert';
import 'package:path_provider/path_provider.dart';
import 'package:crypto/crypto.dart';

class LicenseManager {
  static const String _secretKey = "YOUR_SECRET_KEY";

  static Future<File> _licenseFile() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}/license.key');
  }

  static String _hashKey(String key) {
    final bytes = utf8.encode(key);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  static Future<bool> isLicensed() async {
    final file = await _licenseFile();
    if (await file.exists()) {
      final content = await file.readAsString();
      try {
        final data = jsonDecode(content);
        if (data['hash'] == _hashKey(_secretKey)) {
          final activatedAt = DateTime.parse(data['activatedAt']);
          final now = DateTime.now();
          
          if (now.difference(activatedAt).inDays < 30) {
            return true;
          }
        }
      } catch (_) {}
    }
    return false;
  }

  static Future<bool> activate(String enteredKey) async {
    final file = await _licenseFile();
    if (enteredKey == _secretKey) {
      final data = {
        'hash': _hashKey(_secretKey),
        'activatedAt': DateTime.now().toIso8601String(),
      };
      await file.writeAsString(jsonEncode(data));
      return true;
    }
    return false;
  }
}
