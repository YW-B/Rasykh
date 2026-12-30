import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/backup.dart';
import '../data/progress_repository.dart';
import '../data/reading_prefs.dart';
import '../services/reminder_service.dart';
import '../services/share_service.dart';
import '../theme/app_theme.dart';
import '../theme/glass_widgets.dart';
import '../l10n/l10n.dart';
import '../widgets/ambient_background.dart';

/// Simple settings screen accessible from the Stats dashboard.
class StatsSettingsScreen extends StatefulWidget {
  const StatsSettingsScreen({super.key});

  @override
  State<StatsSettingsScreen> createState() => _StatsSettingsScreenState();
}

class _StatsSettingsScreenState extends State<StatsSettingsScreen> {
  late bool _requireRecall;
  late int _dailyTarget;

  @override
  void initState() {
    super.initState();
    final pc = ProgressController();
    _requireRecall = pc.requireRecallForStats;
    _dailyTarget = pc.dailyTargetAyat;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const AmbientBackground(),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App bar
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        GlassButton(
                          onTap: () => Navigator.of(context).pop(),
                          padding: const EdgeInsets.all(8),
                          child: Icon(
                            Icons.arrow_back,
                            size: 20,
                            color: AppColors.emerald100.withValues(alpha: 0.70),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          context.l10n.settings,
                          style: uiText(
                            context,
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Settings cards
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.only(bottom: 40),
                      children: [
                        _buildLanguagePicker(),
                        const SizedBox(height: 16),
                        ListenableBuilder(
                          listenable: ReadingPrefs(),
                          builder: (context, _) => _buildReading(),
                        ),
                        const SizedBox(height: 16),
                        _buildRecallToggle(),
                        const SizedBox(height: 16),
                        _buildDailyTarget(),
                        const SizedBox(height: 16),
                        ListenableBuilder(
                          listenable: ReminderService(),
                          builder: (context, _) => _buildReminder(),
                        ),
                        const SizedBox(height: 16),
                        _buildBackup(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguagePicker() {
    final controller = LocaleController();
    return GlassPanel(
      borderRadius: 20,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: ValueListenableBuilder<Locale?>(
        valueListenable: controller,
        builder: (context, selected, _) {
          Widget option(String label, Locale? locale) {
            final isSelected = selected?.languageCode == locale?.languageCode;
            return InkWell(
              onTap: () => controller.setLocale(locale),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        style: uiText(
                          context,
                          color: isSelected
                              ? AppColors.emerald400
                              : Colors.white.withValues(alpha: 0.85),
                          fontSize: 15,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                    if (isSelected)
                      const Icon(
                        Icons.check,
                        size: 20,
                        color: AppColors.emerald400,
                      ),
                  ],
                ),
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.language,
                    size: 20,
                    color: AppColors.emerald400,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.language,
                    style: uiText(
                      context,
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              option(context.l10n.deviceLanguage, null),
              for (final entry in kLanguageNames.entries)
                option(entry.value, Locale(entry.key)),
            ],
          );
        },
      ),
    );
  }

  // ---- Reading: Quran text size + night reading ----
  Widget _buildReading() {
    final prefs = ReadingPrefs();
    final l = context.l10n;
    return GlassPanel(
      borderRadius: 20,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.quranTextSize,
            style: uiText(
              context,
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final scale in ReadingPrefs.scales)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => prefs.setQuranScale(scale),
                      child: Container(
                        height: 52,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: prefs.quranScale == scale
                              ? AppColors.emerald500.withValues(alpha: 0.25)
                              : Colors.white.withValues(alpha: 0.04),
                          border: Border.all(
                            color: prefs.quranScale == scale
                                ? AppColors.emerald400
                                : Colors.white.withValues(alpha: 0.08),
                          ),
                        ),
                        child: Text(
                          'ع',
                          style: GoogleFonts.amiri(
                            color: Colors.white,
                            fontSize: 20 * scale,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
              textDirection: TextDirection.rtl,
              style: prefs.quranStyle(22),
            ),
          ),
          const Divider(height: 28, color: Colors.white12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.nightReading,
                      style: uiText(
                        context,
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l.nightReadingDesc,
                      style: uiText(
                        context,
                        color: AppColors.emerald100.withValues(alpha: 0.40),
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Switch.adaptive(
                value: prefs.night,
                activeTrackColor: AppColors.emerald500,
                onChanged: prefs.setNight,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---- Backup: export / restore all on-device data ----
  Widget _buildBackup() {
    final l = context.l10n;
    Widget button(IconData icon, String label, VoidCallback onTap) => Expanded(
      child: OutlinedButton.icon(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.emerald400,
          side: BorderSide(color: AppColors.emerald400.withValues(alpha: 0.45)),
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: Icon(icon, size: 18),
        label: Text(
          label,
          style: uiText(context, color: AppColors.emerald400, fontSize: 13),
        ),
      ),
    );

    return GlassPanel(
      borderRadius: 20,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.backupTitle,
            style: uiText(
              context,
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l.backupDesc,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.40),
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              button(Icons.upload_file, l.exportBackup, _exportBackup),
              const SizedBox(width: 10),
              button(Icons.restore, l.importBackup, _importBackup),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _exportBackup() async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final bytes = await Backup.create();
    try {
      final saved = await ShareService.saveFile(
        bytes,
        fileName: Backup.fileName(),
        mime: 'application/json',
      );
      if (!saved) return;
      messenger.showSnackBar(SnackBar(content: Text(l.backupSaved)));
    } on PlatformException {
      messenger.showSnackBar(SnackBar(content: Text(l.backupSaveFailed)));
    }
  }

  Future<void> _importBackup() async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final material = MaterialLocalizations.of(context);
    final Map<String, Object>? values;
    try {
      final bytes = await ShareService.pickFile();
      if (bytes == null) return;
      values = Backup.parse(bytes);
    } on PlatformException {
      // Unreadable, or far too large to be a backup.
      messenger.showSnackBar(SnackBar(content: Text(l.backupInvalid)));
      return;
    }
    if (!mounted) return;
    if (values == null) {
      messenger.showSnackBar(SnackBar(content: Text(l.backupInvalid)));
      return;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkerEmerald,
        title: Text(
          l.restoreConfirmTitle,
          style: uiText(ctx, color: Colors.white, fontSize: 18),
        ),
        content: Text(
          l.restoreConfirmBody,
          style: uiText(
            ctx,
            color: AppColors.emerald100.withValues(alpha: 0.75),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(material.cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.emerald500,
            ),
            child: Text(l.restoreAction),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await Backup.restore(values);
    // On a new phone the reminder needs permission again.
    final reminder = ReminderService()..reload();
    await reminder.setEnabled(reminder.enabled, l);
    if (!mounted) return;
    final pc = ProgressController();
    setState(() {
      _requireRecall = pc.requireRecallForStats;
      _dailyTarget = pc.dailyTargetAyat;
    });
    messenger.showSnackBar(SnackBar(content: Text(l.backupRestored)));
  }

  // ---- Daily reminder ----
  Widget _buildReminder() {
    final l = context.l10n;
    final reminder = ReminderService();
    final time = TimeOfDay(
      hour: reminder.minutes ~/ 60,
      minute: reminder.minutes % 60,
    );

    return GlassPanel(
      borderRadius: 20,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.reminderTitle,
                  style: uiText(
                    context,
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l.reminderDesc,
                  style: uiText(
                    context,
                    color: AppColors.emerald100.withValues(alpha: 0.40),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                if (reminder.enabled)
                  TextButton.icon(
                    onPressed: () async {
                      final picked = await showTimePicker(
                        context: context,
                        initialTime: time,
                      );
                      if (picked != null) {
                        await reminder.setMinutes(
                          picked.hour * 60 + picked.minute,
                          l,
                        );
                      }
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.emerald400,
                      padding: EdgeInsets.zero,
                    ),
                    icon: const Icon(Icons.schedule, size: 18),
                    label: Text(
                      time.format(context),
                      style: uiText(
                        context,
                        color: AppColors.emerald400,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch.adaptive(
            value: reminder.enabled,
            activeTrackColor: AppColors.emerald500,
            onChanged: (v) async {
              final messenger = ScaffoldMessenger.of(context);
              final allowed = await reminder.setEnabled(v, l);
              if (!allowed) {
                messenger.showSnackBar(
                  SnackBar(content: Text(l.reminderDenied)),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRecallToggle() {
    return GlassPanel(
      borderRadius: 20,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.requireRecall,
                  style: uiText(
                    context,
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.requireRecallDesc,
                  style: uiText(
                    context,
                    color: AppColors.emerald100.withValues(alpha: 0.40),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch.adaptive(
            value: _requireRecall,
            activeTrackColor: AppColors.emerald500,
            onChanged: (v) {
              setState(() => _requireRecall = v);
              ProgressController().setRequireRecallForStats(v);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDailyTarget() {
    return GlassPanel(
      borderRadius: 20,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.dailyTargetLabel,
            style: uiText(
              context,
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            context.l10n.dailyTargetDesc,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.40),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // Minus
              GlassButton(
                onTap: () {
                  if (_dailyTarget > 1) {
                    setState(() => _dailyTarget--);
                    ProgressController().setDailyTargetAyat(_dailyTarget);
                  }
                },
                padding: const EdgeInsets.all(8),
                child: const Icon(
                  Icons.remove,
                  size: 20,
                  color: AppColors.emerald400,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                '$_dailyTarget',
                style: GoogleFonts.amiri(color: Colors.white, fontSize: 32),
              ),
              const SizedBox(width: 4),
              Text(
                context.l10n.ayatWord(_dailyTarget),
                style: uiText(
                  context,
                  color: AppColors.emerald200.withValues(alpha: 0.50),
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 16),
              // Plus
              GlassButton(
                onTap: () {
                  if (_dailyTarget < 50) {
                    setState(() => _dailyTarget++);
                    ProgressController().setDailyTargetAyat(_dailyTarget);
                  }
                },
                padding: const EdgeInsets.all(8),
                child: const Icon(
                  Icons.add,
                  size: 20,
                  color: AppColors.emerald400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
