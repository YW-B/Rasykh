import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../l10n/l10n.dart';
import 'maqamat_screen.dart';

/// Voice module tab with sub-tabs (Maqamat, more to come).
class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  context.l10n.navVoice,
                  style: uiText(
                    context,
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Tab bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: AppColors.emerald500.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.emerald500.withValues(alpha: 0.30),
                  ),
                ),
                dividerHeight: 0,
                labelStyle: uiText(
                  context,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: uiText(
                  context,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
                labelColor: AppColors.emerald400,
                unselectedLabelColor: AppColors.emerald100.withValues(
                  alpha: 0.40,
                ),
                tabs: [
                  Tab(text: context.l10n.maqamat),
                  Tab(text: context.l10n.voiceQuiz),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Tab views
            Expanded(
              child: TabBarView(
                children: [
                  const MaqamatScreen(),
                  // Voice Quiz placeholder
                  Center(
                    child: Text(
                      context.l10n.voiceQuizSoon,
                      style: uiText(
                        context,
                        color: AppColors.emerald100.withValues(alpha: 0.50),
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
