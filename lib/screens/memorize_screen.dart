import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/quran_repository.dart';
import '../data/reading_prefs.dart';
import '../theme/app_theme.dart';
import '../theme/glass_widgets.dart';
import '../l10n/l10n.dart';
import 'known_surahs_screen.dart';
import 'mutasawi_session_screen.dart';

/// Memorize tab — pick a surah, then navigate into a Mutasawi session.
class MemorizeScreen extends StatelessWidget {
  const MemorizeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListenableBuilder(
        listenable: ReadingPrefs(),
        builder: (context, _) {
          final surahs = QuranRepository().getAllSurahs();
          // Juz 'Amma first: An-Nas backwards, the order most learners use.
          final ordered = ReadingPrefs().juzAmmaFirst
              ? surahs.reversed.toList()
              : surahs;
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            children: [
              _buildHeader(context),
              const SizedBox(height: 16),
              _buildOrderToggle(context),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const KnownSurahsScreen(),
                    ),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.emerald400,
                    padding: EdgeInsets.zero,
                  ),
                  icon: const Icon(Icons.done_all, size: 18),
                  label: Text(
                    context.l10n.knownOpen,
                    style: uiText(
                      context,
                      color: AppColors.emerald400,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              ...ordered.map((surah) => _buildSurahTile(context, surah)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildOrderToggle(BuildContext context) {
    final prefs = ReadingPrefs();
    Widget chip(String label, bool juzAmma) {
      final selected = prefs.juzAmmaFirst == juzAmma;
      return ChoiceChip(
        label: Text(
          label,
          style: uiText(
            context,
            fontSize: 12,
            color: selected
                ? AppColors.darkerEmerald
                : AppColors.emerald100.withValues(alpha: 0.75),
          ),
        ),
        selected: selected,
        showCheckmark: false,
        selectedColor: AppColors.emerald400,
        backgroundColor: Colors.white.withValues(alpha: 0.05),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.10)),
        onSelected: (_) => prefs.setJuzAmmaFirst(juzAmma),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        chip(context.l10n.orderMushaf, false),
        chip(context.l10n.orderJuzAmma, true),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.mutasawiMethodCaps,
          style: uiText(
            context,
            color: AppColors.emerald200.withValues(alpha: 0.50),
            fontSize: 11,
            letterSpacing: 2,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          context.l10n.chooseSurahToMemorize,
          style: uiText(
            context,
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          context.l10n.mutasawiExplainer,
          style: uiText(
            context,
            color: AppColors.emerald100.withValues(alpha: 0.40),
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildSurahTile(BuildContext context, Surah surah) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassPanel(
        borderRadius: 16,
        padding: const EdgeInsets.all(18),
        child: InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => MutasawiSessionScreen(surah: surah),
              ),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Row(
            children: [
              // Surah number circle
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.emerald500.withValues(alpha: 0.08),
                  border: Border.all(
                    color: AppColors.emerald500.withValues(alpha: 0.25),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  surah.number.toString(),
                  style: GoogleFonts.amiri(
                    color: AppColors.emerald200,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      surahTitle(context, surah),
                      style: uiText(
                        context,
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        surahSubtitle(context, surah),
                        context.l10n.ayatCount(surah.ayat.length),
                      ].where((t) => t.isNotEmpty).join(' • '),
                      style: uiText(
                        context,
                        color: AppColors.emerald100.withValues(alpha: 0.40),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: AppColors.emerald100.withValues(alpha: 0.40),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
