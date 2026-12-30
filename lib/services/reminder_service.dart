import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/progress_repository.dart';
import '../l10n/l10n.dart';

/// The optional daily reminder (see ReminderReceiver.kt). The phone shows it
/// by itself, so nothing leaves the device.
class ReminderService extends ChangeNotifier {
  static final ReminderService _instance = ReminderService._();
  factory ReminderService() => _instance;
  ReminderService._();

  static const _channel = MethodChannel('rasykh/reminder');
  static const _kOn = 'reminder_on';
  static const _kMinutes = 'reminder_minutes';

  SharedPreferences? _prefs;
  bool enabled = false;

  /// Time of day in minutes after midnight. 8 pm by default.
  int minutes = 20 * 60;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    reload();
  }

  void reload() {
    enabled = _prefs?.getBool(_kOn) ?? false;
    minutes = _prefs?.getInt(_kMinutes) ?? 20 * 60;
    notifyListeners();
  }

  /// Turns the reminder on or off. Returns false when it stays off because
  /// notifications aren't allowed.
  Future<bool> setEnabled(bool on, AppLocalizations l) async {
    final allowed =
        !on ||
        (await _channel.invokeMethod<bool>('requestPermission') ?? false);
    enabled = on && allowed;
    notifyListeners();
    await _prefs?.setBool(_kOn, enabled);
    await sync(l);
    return allowed;
  }

  Future<void> setMinutes(int value, AppLocalizations l) async {
    minutes = value;
    notifyListeners();
    await _prefs?.setInt(_kMinutes, value);
    await sync(l);
  }

  /// Hands the current schedule, texts and review dates to Android.
  Future<void> sync(AppLocalizations l) async {
    final pc = ProgressController();
    final last = pc.lastActiveDate;
    try {
      await _channel.invokeMethod<void>('sync', {
        'enabled': enabled,
        'minutes': minutes,
        'channelName': l.reminderTitle,
        'title': l.todayPlan,
        'dueLabel': l.todayReviews,
        'body': l.reminderBody,
        'dueDays': pc.dueDays.join(','),
        'lastDay': last == null ? 0 : ProgressController.epochDay(last),
      });
    } on PlatformException {
      // The reminder is a convenience; never let it break the app.
    } on MissingPluginException {
      // Not running on Android (tests).
    }
  }
}
