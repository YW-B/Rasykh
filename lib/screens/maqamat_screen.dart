import 'package:flutter/material.dart';
import '../data/maqamat_data.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/glass_widgets.dart';

/// Scrollable list of Maqam lessons in the current app language.
class MaqamatScreen extends StatelessWidget {
  const MaqamatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessons = maqamLessonsFor(
      Localizations.localeOf(context).languageCode,
    );
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
      itemCount: lessons.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final lesson = lessons[index];
        return GlassPanel(
          borderRadius: 20,
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Title
              Text(
                lesson.title,
                style: uiText(
                  context,
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              // Divider
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                    colors: [
                      AppColors.emerald500.withValues(alpha: 0.40),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Body
              Text(
                lesson.body,
                style: uiText(
                  context,
                  color: AppColors.emerald100.withValues(alpha: 0.70),
                  fontSize: 15,
                  height: 1.7,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
