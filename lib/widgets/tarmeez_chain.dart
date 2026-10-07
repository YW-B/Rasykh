import 'package:flutter/material.dart';
import '../data/quran_repository.dart';
import '../data/tarmeez_repository.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';

/// Opens the Tarmeez (طريقة الترميز) sheet for one chunk: every section's
/// ayat as a chain of emoji boxes, read right-to-left.
Future<void> showTarmeezChain(
  BuildContext context, {
  required int surahNumber,
  required int chunkIndex,
  required List<List<Ayah>> sections,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _TarmeezSheet(
      surahNumber: surahNumber,
      chunkIndex: chunkIndex,
      sections: sections,
    ),
  );
}

class _TarmeezSheet extends StatelessWidget {
  final int surahNumber;
  final int chunkIndex;
  final List<List<Ayah>> sections;

  const _TarmeezSheet({
    required this.surahNumber,
    required this.chunkIndex,
    required this.sections,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.darkerEmerald,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          border: Border.all(color: AppColors.glassBorder),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.20),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  context.l10n.tarmeezTitle,
                  textAlign: TextAlign.center,
                  style: uiText(
                    context,
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  context.l10n.partN(chunkIndex + 1),
                  style: uiText(
                    context,
                    color: AppColors.emerald200.withValues(alpha: 0.70),
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 20),
                for (int i = 0; i < sections.length; i++)
                  if (sections[i].isNotEmpty) ...[
                    _buildSection(context, i, sections[i]),
                    const SizedBox(height: 18),
                  ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, int index, List<Ayah> ayat) {
    final repo = TarmeezRepository();
    // The chain reads right-to-left (Quran order), so its label sits on the
    // right in every language.
    return Column(
      textDirection: TextDirection.rtl,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.sectionN(index + 1),
          style: uiText(
            context,
            color: AppColors.emerald200,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: Wrap(
            textDirection: TextDirection.rtl,
            spacing: 0,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (int j = 0; j < ayat.length; j++) ...[
                if (j > 0) const _Connector(),
                TarmeezBox(
                  emoji: repo.emojiFor(surahNumber, ayat[j].number),
                  ayahNumber: ayat[j].number,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Connector extends StatelessWidget {
  const _Connector();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 2,
      color: AppColors.emerald400.withValues(alpha: 0.50),
    );
  }
}

/// A single framed emoji with its ayah number underneath.
class TarmeezBox extends StatelessWidget {
  final String? emoji;
  final int ayahNumber;
  final double size;

  const TarmeezBox({
    super.key,
    required this.emoji,
    required this.ayahNumber,
    this.size = 52,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(size * 0.22),
            border: Border.all(
              color: AppColors.emerald400.withValues(alpha: 0.45),
              width: 1.5,
            ),
          ),
          child: Text(
            emoji ?? '•',
            style: TextStyle(
              fontSize: size * 0.52,
              color: AppColors.emerald100,
            ),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          '$ayahNumber',
          style: uiText(
            context,
            color: AppColors.emerald100.withValues(alpha: 0.45),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
