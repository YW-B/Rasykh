import 'package:flutter/material.dart';

import '../data/progress_repository.dart';
import '../data/quran_repository.dart';
import '../data/reading_prefs.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/glass_widgets.dart';

/// Ayah numbers in [ayat] whose join to the next ayah was missed in recall.
List<int> weakJoinsIn(int surahNumber, List<Ayah> ayat) {
  final pc = ProgressController();
  return [
    for (int i = 0; i < ayat.length - 1; i++)
      if (ayat[i + 1].number == ayat[i].number + 1 &&
          pc.isWeakJoin(surahNumber, ayat[i].number))
        ayat[i].number,
  ];
}

/// Flashcards for the joins between ayat the user got wrong in the recall
/// game: the end of one ayah, tap to reveal how the next one begins.
class WeakJoinsCard extends StatelessWidget {
  final int surahNumber;
  final List<Ayah> ayat;

  const WeakJoinsCard({
    super.key,
    required this.surahNumber,
    required this.ayat,
  });

  @override
  Widget build(BuildContext context) {
    final joins = weakJoinsIn(surahNumber, ayat);
    if (joins.isEmpty) return const SizedBox.shrink();
    final byNumber = {for (final a in ayat) a.number: a};

    return GlassPanel(
      borderRadius: 20,
      borderColor: AppColors.amber400.withValues(alpha: 0.35),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.link_off, size: 20, color: AppColors.amber400),
              const SizedBox(width: 8),
              Text(
                context.l10n.weakJoinsTitle,
                style: uiText(
                  context,
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            context.l10n.weakJoinsDesc,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.50),
              fontSize: 12,
              height: 1.4,
            ),
          ),
          for (final n in joins)
            _JoinTile(before: byNumber[n]!, after: byNumber[n + 1]!),
        ],
      ),
    );
  }
}

class _JoinTile extends StatefulWidget {
  final Ayah before;
  final Ayah after;

  const _JoinTile({required this.before, required this.after});

  @override
  State<_JoinTile> createState() => _JoinTileState();
}

class _JoinTileState extends State<_JoinTile> {
  bool _revealed = false;

  static List<String> _words(String t) =>
      t.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();

  @override
  Widget build(BuildContext context) {
    final style = ReadingPrefs().quranStyle(20).copyWith(height: 1.9);
    final end = _words(widget.before.arabic);
    final start = _words(widget.after.arabic);
    final tail = end.length > 4
        ? '… ${end.sublist(end.length - 4).join(' ')}'
        : end.join(' ');
    final head = start.length > 4
        ? '${start.take(4).join(' ')} …'
        : start.join(' ');

    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => setState(() => _revealed = !_revealed),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '$tail ﴿${widget.before.number}﴾',
                textDirection: TextDirection.rtl,
                style: style,
              ),
              const Icon(Icons.south, size: 16, color: AppColors.amber400),
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 200),
                crossFadeState: _revealed
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                firstChild: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Icon(
                      Icons.visibility_outlined,
                      size: 20,
                      color: AppColors.emerald100.withValues(alpha: 0.45),
                    ),
                  ),
                ),
                secondChild: Text(
                  head,
                  textDirection: TextDirection.rtl,
                  style: style.copyWith(color: AppColors.emerald200),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
