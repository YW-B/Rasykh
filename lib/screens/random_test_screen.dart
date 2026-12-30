import 'package:flutter/material.dart';

import '../data/progress_repository.dart';
import '../data/reading_prefs.dart';
import '../data/recall_questions.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/glass_widgets.dart';
import '../widgets/ambient_background.dart';

/// Tests like a teacher does: shows an ayah from anywhere the user has
/// memorized and asks them to continue. The user recites, reveals the next
/// ayah and marks themselves.
class RandomTestScreen extends StatefulWidget {
  const RandomTestScreen({super.key});

  @override
  State<RandomTestScreen> createState() => _RandomTestScreenState();
}

class _RandomTestScreenState extends State<RandomTestScreen> {
  late List<ContinueQuestion> _questions;
  int _index = 0;
  int _correct = 0;
  bool _revealed = false;

  bool get _finished => _index >= _questions.length;

  @override
  void initState() {
    super.initState();
    _questions = buildRandomTest();
  }

  void _restart() => setState(() {
    _questions = buildRandomTest();
    _index = 0;
    _correct = 0;
    _revealed = false;
  });

  void _answer(bool knew) {
    final q = _questions[_index];
    final pc = ProgressController();
    if (knew) {
      pc.clearWeakJoin(q.surah.number, q.prompt.number);
    } else {
      pc.markWeakJoin(q.surah.number, q.prompt.number);
    }
    setState(() {
      if (knew) _correct++;
      _index++;
      _revealed = false;
    });
    if (_finished) pc.recordRevision();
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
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
                        Expanded(
                          child: Text(
                            context.l10n.randomTest,
                            style: uiText(
                              context,
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: _finished ? _buildResult() : _buildQuestion(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestion() {
    final l = context.l10n;
    final q = _questions[_index];
    final prefs = ReadingPrefs();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 8, bottom: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.questionOf(_index + 1, _questions.length),
            style: uiText(
              context,
              color: AppColors.emerald200.withValues(alpha: 0.60),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.randomTestDesc,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.60),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),
          GlassPanel(
            borderRadius: 20,
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  surahTitle(context, q.surah),
                  style: uiText(
                    context,
                    color: AppColors.amber400.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${q.prompt.arabic} ﴿${q.prompt.number}﴾',
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  style: prefs.quranStyle(26),
                ),
                if (_revealed) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Icon(Icons.south, color: AppColors.amber400),
                  ),
                  Text(
                    '${q.next.arabic} ﴿${q.next.number}﴾',
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    style: prefs
                        .quranStyle(26)
                        .copyWith(color: AppColors.emerald200),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (!_revealed)
            _button(
              l.showNext,
              Icons.visibility_outlined,
              () => setState(() => _revealed = true),
            )
          else
            Row(
              children: [
                Expanded(
                  child: _button(
                    l.iMissedIt,
                    Icons.refresh,
                    () => _answer(false),
                    filled: false,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _button(l.iKnewIt, Icons.check, () => _answer(true)),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildResult() {
    final l = context.l10n;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 60),
        child: Column(
          children: [
            const Icon(Icons.psychology, size: 72, color: AppColors.emerald400),
            const SizedBox(height: 20),
            Text(
              l.testResult(_correct, _questions.length),
              textAlign: TextAlign.center,
              style: uiText(context, color: Colors.white, fontSize: 22),
            ),
            const SizedBox(height: 32),
            _button(l.testAgain, Icons.refresh, _restart),
            const SizedBox(height: 12),
            _button(
              l.backToSurahs,
              Icons.arrow_back,
              () => Navigator.of(context).pop(),
              filled: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _button(
    String label,
    IconData icon,
    VoidCallback onTap, {
    bool filled = true,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: filled
            ? AppColors.emerald500
            : Colors.white.withValues(alpha: 0.06),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      icon: Icon(icon, size: 20),
      label: Text(
        label,
        textAlign: TextAlign.center,
        style: uiText(
          context,
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
