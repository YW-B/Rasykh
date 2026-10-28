import 'dart:convert';
import 'dart:typed_data';

import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';
import 'progress_repository.dart';
import 'reading_prefs.dart';

/// Saves and restores everything the app stores on the phone — progress,
/// settings and language — as one small JSON file the user keeps.
class Backup {
  static const _app = 'rasykh';
  static const _version = 1;

  static Future<Uint8List> create() async {
    final prefs = await SharedPreferences.getInstance();
    final values = <String, Map<String, Object?>>{};
    for (final key in prefs.getKeys()) {
      final v = prefs.get(key);
      final type = switch (v) {
        bool _ => 'b',
        int _ => 'i',
        double _ => 'd',
        String _ => 's',
        List _ => 'l',
        _ => null,
      };
      if (type != null) values[key] = {'t': type, 'v': v};
    }
    final json = {
      'app': _app,
      'version': _version,
      'createdAt': DateTime.now().toIso8601String(),
      'prefs': values,
    };
    return Uint8List.fromList(utf8.encode(jsonEncode(json)));
  }

  static String fileName() {
    final d = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return 'rasykh-backup-${d.year}-${two(d.month)}-${two(d.day)}.json';
  }

  /// Parses [bytes]; returns null when it isn't a Rasykh backup.
  static Map<String, Map<String, dynamic>>? parse(Uint8List bytes) {
    try {
      final json = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      if (json['app'] != _app || json['prefs'] is! Map) return null;
      return (json['prefs'] as Map).map(
        (k, v) => MapEntry(k as String, Map<String, dynamic>.from(v as Map)),
      );
    } catch (_) {
      return null;
    }
  }

  /// Replaces all stored data with the backup's and reloads the app state.
  static Future<void> restore(Map<String, Map<String, dynamic>> values) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    for (final e in values.entries) {
      final v = e.value['v'];
      switch (e.value['t']) {
        case 'b':
          await prefs.setBool(e.key, v as bool);
        case 'i':
          await prefs.setInt(e.key, (v as num).toInt());
        case 'd':
          await prefs.setDouble(e.key, (v as num).toDouble());
        case 's':
          await prefs.setString(e.key, v as String);
        case 'l':
          await prefs.setStringList(e.key, [for (final x in v as List) '$x']);
      }
    }
    ProgressController().reloadFromPrefs();
    ReadingPrefs().reload();
    await LocaleController().init();
  }
}
