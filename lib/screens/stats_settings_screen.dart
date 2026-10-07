import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/progress_repository.dart';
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
                        _buildRecallToggle(),
                        const SizedBox(height: 16),
                        _buildDailyTarget(),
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
