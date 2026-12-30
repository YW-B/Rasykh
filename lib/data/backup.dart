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

  /// Every key a backup may contain, with the check its value must pass.
  /// Anything else in the file is ignored.
  static final Map<String, bool Function(Object?)> _schema = {
    'last_position_json': _validPosition,
    'chunk_progress_map_json': _validChunks,
    'total_ayat_memorized': (v) => _intIn(v, 0, 6236),
    'streak_days': (v) => _intIn(v, 0, 100000),
    'last_active_date': (v) => v is String && DateTime.tryParse(v) != null,
    'require_recall_for_stats': (v) => v is bool,
    'daily_target_ayat': (v) => _intIn(v, 1, 50),
    'celebrated_milestones': _validStrings,
    'weak_joins': _validStrings,
    'today_ayat_date': (v) => v is String,
    'today_ayat_count': (v) => _intIn(v, 0, 6236),
    'quran_text_scale': (v) => v is num && v > 0 && v < 10,
    'night_reading': (v) => v is bool,
    'drill_hide_mode': (v) => v is String,
    'juz_amma_first': (v) => v is bool,
    'reminder_on': (v) => v is bool,
    'reminder_minutes': (v) => _intIn(v, 0, 1439),
    'app_locale': (v) => v is String && kLanguageNames.containsKey(v),
  };

  static bool _intIn(Object? v, int min, int max) =>
      v is int && v >= min && v <= max;

  static bool _validStrings(Object? v) =>
      v is List && v.every((x) => x is String);

  static bool _validPosition(Object? v) {
    final p = LastPosition.fromJson(
      jsonDecode(v as String) as Map<String, dynamic>,
    );
    return _intIn(p.surahNumber, 1, 114) &&
        _intIn(p.chunkIndex, 0, 28) &&
        _intIn(p.ayahNumber, 1, 286);
  }

  static bool _validChunks(Object? v) {
    final map = jsonDecode(v as String) as Map<String, dynamic>;
    return map.entries.every((e) {
      final c = ChunkProgress.fromJson(e.value as Map<String, dynamic>);
      return c.key == e.key &&
          _intIn(c.surahNumber, 1, 114) &&
          _intIn(c.chunkIndex, 0, 28) &&
          _intIn(c.ayatCount, 0, 10) &&
          _intIn(c.completedSections, 0, 3) &&
          _intIn(c.ease, 100, 300) &&
          _intIn(c.intervalDays, 0, 60);
    });
  }

  static Future<Uint8List> create() async {
    final prefs = await SharedPreferences.getInstance();
    final values = <String, Map<String, Object?>>{};
    for (final key in _schema.keys) {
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

  /// Reads and checks a whole backup. Returns null when it isn't a Rasykh
  /// backup or when any value in it is damaged, so nothing is ever replaced
  /// with data the app can't read.
  static Map<String, Object>? parse(Uint8List bytes) {
    try {
      final json = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      if (json['app'] != _app) return null;
      final values = <String, Object>{};
      for (final e in (json['prefs'] as Map<String, dynamic>).entries) {
        final valid = _schema[e.key];
        if (valid == null) continue;
        final v = (e.value as Map<String, dynamic>)['v'];
        if (!valid(v)) return null;
        values[e.key] = v as Object;
      }
      return values.isEmpty ? null : values;
    } catch (_) {
      return null;
    }
  }

  /// Replaces all stored data with the backup's and reloads the app state.
  /// [values] must come from [parse]. If saving fails part-way, the previous
  /// data is put back.
  static Future<void> restore(Map<String, Object> values) async {
    final prefs = await SharedPreferences.getInstance();
    final previous = <String, Object>{
      for (final key in _schema.keys)
        if (prefs.get(key) case final Object v) key: v,
    };
    try {
      await _replaceAll(prefs, values);
    } catch (_) {
      await _replaceAll(prefs, previous);
      rethrow;
    } finally {
      ProgressController().reloadFromPrefs();
      ReadingPrefs().reload();
      await LocaleController().init();
    }
  }

  static Future<void> _replaceAll(
    SharedPreferences prefs,
    Map<String, Object> values,
  ) async {
    for (final key in _schema.keys) {
      final v = values[key];
      if (v == null) {
        await prefs.remove(key);
      } else if (key == 'quran_text_scale') {
        // JSON may turn 1.0 into 1.
        await prefs.setDouble(key, (v as num).toDouble());
      } else if (v is bool) {
        await prefs.setBool(key, v);
      } else if (v is int) {
        await prefs.setInt(key, v);
      } else if (v is String) {
        await prefs.setString(key, v);
      } else if (v is List) {
        await prefs.setStringList(key, v.cast<String>().toList());
      }
    }
  }
}
