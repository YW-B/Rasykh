import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/quran_repository.dart';
import '../data/progress_repository.dart';
import '../data/mutasawi_logic.dart';
import '../data/surah_names.dart';
import '../theme/app_theme.dart';
import '../theme/glass_widgets.dart';
import '../l10n/l10n.dart';
import 'mutasawi_session_screen.dart';
import 'random_test_screen.dart';
import 'recall_challenge_screen.dart';
import 'stats_settings_screen.dart';

/// Library / Home screen — live Hifz dashboard.
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final _progress = ProgressController();
  final _repo = QuranRepository();
  String _searchQuery = '';

  // Normalizes Arabic/English strings for search.
  static String normalizeQuery(String value) {
    var v = value.trim().toLowerCase();

    // Normalize common variations of "Al" at the start.
    if (v.startsWith('al-')) v = v.substring(3);
    if (v.startsWith('al ')) v = v.substring(3);

    // Remove optional "sura/surah" in English.
    if (v.startsWith('sura ')) v = v.substring(5);
    if (v.startsWith('surah ')) v = v.substring(6);

    // Remove optional "سورة" prefix in Arabic (with or without space).
    if (v.startsWith('سورة ')) v = v.substring('سورة '.length);
    if (v.startsWith('سورة')) v = v.substring('سورة'.length);

    // Strip common Arabic diacritics (harakat) so text without
    // tashkeel still matches.
    const diacritics = [
      '\u064E',
      '\u064B',
      '\u064F',
      '\u064C',
      '\u0650',
      '\u064D',
      '\u0652',
      '\u0651',
    ];
    for (final d in diacritics) {
      v = v.replaceAll(d, '');
    }

    return v;
  }

  List<Surah> _filterSurahs(List<Surah> source) {
    final q = normalizeQuery(_searchQuery);
    if (q.isEmpty) return source;
    return source.where((s) {
      final canonicalArabic = normalizeQuery(
        SurahSearchNames.arabic[s.number] ?? s.name,
      );
      final canonicalEnglish = normalizeQuery(
        SurahSearchNames.english[s.number] ?? s.english,
      );
      return canonicalArabic.contains(q) || canonicalEnglish.contains(q);
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _progress.addListener(_onChanged);
  }

  @override
  void dispose() {
    _progress.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  void _openSurah(Surah surah) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => MutasawiSessionScreen(surah: surah),
          ),
        )
        .then((_) {
          // Refresh when coming back from session
          if (mounted) setState(() {});
        });
  }

  @override
  Widget build(BuildContext context) {
    final surahProgress = _progress.loadAllSurahProgress();
    final allSurahs = _repo.getAllSurahs();
    final lastPos = _progress.lastPosition;

    final startedNumbers = <int>{
      ...surahProgress.keys,
      if (lastPos != null) lastPos.surahNumber,
    };

    final notStarted = <Surah>[];
    final inProgress = <Surah>[];
    final completed = <Surah>[];

    for (final s in allSurahs) {
      final sp = surahProgress[s.number];
      final totalChunks = buildChunks(s.ayat).length;

      if (!startedNumbers.contains(s.number)) {
        notStarted.add(s);
      } else if (sp != null &&
          sp.chunksCompleted >= totalChunks &&
          totalChunks > 0) {
        completed.add(s);
      } else {
        inProgress.add(s);
      }
    }

    final inProgressFiltered = _filterSurahs(inProgress);
    final completedFiltered = _filterSurahs(completed);
    final notStartedFiltered = _filterSurahs(notStarted);

    final noResults =
        _searchQuery.trim().isNotEmpty &&
        inProgressFiltered.isEmpty &&
        completedFiltered.isEmpty &&
        notStartedFiltered.isEmpty;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          _buildSearchBar(),
          const SizedBox(height: 28),
          _buildTodayCard(),
          if (_progress.canTest) ...[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const RandomTestScreen()),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: AppColors.emerald400.withValues(alpha: 0.40),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(
                Icons.shuffle,
                size: 18,
                color: AppColors.emerald400,
              ),
              label: Text(
                context.l10n.randomTest,
                style: uiText(
                  context,
                  color: AppColors.emerald400,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          _buildContinueCard(lastPos),
          const SizedBox(height: 28),

          if (noResults)
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(
                context.l10n.noSearchResults,
                style: uiText(
                  context,
                  color: Colors.white.withValues(alpha: 0.60),
                  fontSize: 13,
                ),
              ),
            ),

          // In Progress surahs
          if (inProgressFiltered.isNotEmpty) ...[
            _sectionTitle(
              context.l10n.sectionInProgress,
              count: inProgressFiltered.length,
            ),
            const SizedBox(height: 12),
            ...inProgressFiltered.map(
              (s) => _buildSurahCard(s, surahProgress[s.number]),
            ),
            const SizedBox(height: 24),
          ],

          // Completed surahs
          if (completedFiltered.isNotEmpty) ...[
            _sectionTitle(
              context.l10n.sectionCompleted,
              count: completedFiltered.length,
            ),
            const SizedBox(height: 12),
            ...completedFiltered.map(
              (s) => _buildSurahCard(s, surahProgress[s.number]),
            ),
            const SizedBox(height: 24),
          ],

          // Not Started surahs
          if (notStartedFiltered.isNotEmpty) ...[
            _sectionTitle(
              context.l10n.sectionNotStarted,
              count: notStartedFiltered.length,
            ),
            const SizedBox(height: 12),
            ...notStartedFiltered.map((s) => _buildSurahCard(s, null)),
          ],
        ],
      ),
    );
  }

  // ===========================================================================
  // Header
  // ===========================================================================
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _progress.streakDays > 0
                    ? '🔥 ${context.l10n.dayStreak(_progress.streakDays)}'
                    : context.l10n.appNameCaps,
                style: uiText(
                  context,
                  color: AppColors.emerald200,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  style: uiText(
                    context,
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w300,
                  ),
                  children: [
                    TextSpan(text: context.l10n.welcomePrefix),
                    TextSpan(
                      text: context.l10n.welcomeName,
                      style: uiText(
                        context,
                        color: AppColors.emerald400,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        GlassButton(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const StatsSettingsScreen()),
          ),
          child: Icon(
            Icons.settings_outlined,
            size: 20,
            color: AppColors.emerald100.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // Search Bar
  // ===========================================================================
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: TextField(
        style: uiText(context, color: AppColors.emerald100),
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: context.l10n.searchHint,
          hintStyle: uiText(
            context,
            color: AppColors.emerald100.withValues(alpha: 0.30),
          ),
          prefixIcon: Icon(
            Icons.search,
            color: AppColors.emerald100.withValues(alpha: 0.40),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // Continue Memorizing card
  // ===========================================================================
  Widget _buildContinueCard(LastPosition? lastPos) {
    final Surah? surah = lastPos != null
        ? _repo.getSurah(lastPos.surahNumber)
        : null;

    final l = context.l10n;
    final String surahName = surah != null
        ? surahTitle(context, surah)
        : l.startMemorizing;
    final String surahNum = surah != null ? '${surah.number}' : '—';
    final String subtitle = lastPos != null
        ? l.continuePosition(lastPos.ayahNumber, lastPos.chunkIndex + 1)
        : l.pickSurahToBegin;

    return GestureDetector(
      onTap: surah != null ? () => _openSurah(surah) : null,
      child: GlassPanel(
        borderRadius: 24,
        padding: const EdgeInsets.all(20),
        child: Stack(
          children: [
            Positioned(
              top: -40,
              right: -40,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.emerald500.withValues(alpha: 0.10),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Number badge
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.emerald500.withValues(alpha: 0.05),
                        border: Border.all(
                          color: AppColors.emerald500.withValues(alpha: 0.30),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        surahNum,
                        style: GoogleFonts.amiri(
                          color: AppColors.emerald200,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l.continueMemorizingCaps,
                            style: uiText(
                              context,
                              color: AppColors.emerald200,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            surahName,
                            style: uiText(
                              context,
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            subtitle,
                            style: uiText(
                              context,
                              color: AppColors.emerald100.withValues(
                                alpha: 0.60,
                              ),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Stats chips
                Row(
                  children: [
                    _statChip(
                      Icons.auto_awesome,
                      l.ayatCount(_progress.totalAyatMemorized),
                    ),
                    const SizedBox(width: 12),
                    _statChip(
                      Icons.local_fire_department,
                      '${_progress.streakDays} ${l.daysWord(_progress.streakDays)}',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Expanded(child: SizedBox.shrink()),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.emerald500,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.emerald500.withValues(alpha: 0.4),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.play_arrow, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // Today's plan: reviews first, then new ayat toward the daily target.
  Widget _buildTodayCard() {
    final l = context.l10n;
    final due = _progress.chunksNeedingRecall(limit: 1 << 30);
    final newToday = _progress.ayatMemorizedToday;
    final target = _progress.dailyTargetAyat;

    return GlassPanel(
      borderRadius: 20,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.today, size: 18, color: AppColors.amber400),
              const SizedBox(width: 8),
              Text(
                l.todayPlan,
                style: uiText(
                  context,
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _todayRow(
            Icons.psychology,
            l.todayReviews,
            due.isEmpty ? l.todayAllReviewed : '${due.length}',
            done: due.isEmpty,
          ),
          const SizedBox(height: 8),
          _todayRow(
            Icons.auto_awesome,
            l.todayNewAyat,
            '$newToday / $target',
            done: newToday >= target,
          ),
          if (due.isNotEmpty) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _openReview(due.first),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.emerald500,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.play_arrow, size: 20),
                label: Text(
                  l.startReview,
                  style: uiText(
                    context,
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _todayRow(
    IconData icon,
    String label,
    String value, {
    required bool done,
  }) {
    return Row(
      children: [
        Icon(
          done ? Icons.check_circle : icon,
          size: 16,
          color: done
              ? AppColors.emerald400
              : AppColors.emerald100.withValues(alpha: 0.55),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.75),
              fontSize: 13,
            ),
          ),
        ),
        Text(
          value,
          style: uiText(
            context,
            color: done ? AppColors.emerald400 : Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  void _openReview(ChunkProgress cp) {
    final surah = _repo.getSurah(cp.surahNumber);
    if (surah == null) return;
    final chunks = buildChunks(surah.ayat);
    if (cp.chunkIndex >= chunks.length) return;
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => RecallChallengeScreen(
              surah: surah,
              chunk: chunks[cp.chunkIndex],
            ),
          ),
        )
        .then((_) {
          if (mounted) setState(() {});
        });
  }

  Widget _statChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.emerald400),
          const SizedBox(width: 6),
          Text(
            label,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.60),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // Section Title
  // ===========================================================================
  Widget _sectionTitle(String title, {int? count}) {
    return Row(
      children: [
        Text(
          title,
          style: uiText(
            context,
            color: Colors.white.withValues(alpha: 0.80),
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (count != null) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.emerald500.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$count',
              style: uiText(
                context,
                color: AppColors.emerald400,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    );
  }

  // ===========================================================================
  // Surah Card
  // ===========================================================================
  Widget _buildSurahCard(Surah surah, SurahProgress? sp) {
    final totalAyat = surah.ayat.length;
    final memorized = sp?.totalAyatMemorized ?? 0;
    final fraction = totalAyat > 0 ? memorized / totalAyat : 0.0;
    final totalChunks = buildChunks(surah.ayat).length;
    final chunksCompleted = sp?.chunksCompleted ?? 0;
    final subtitleText = surahSubtitle(context, surah);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () => _openSurah(surah),
        child: GlassPanel(
          borderRadius: 16,
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Number
                  SizedBox(
                    width: 32,
                    child: Text(
                      surah.number.toString().padLeft(2, '0'),
                      style: GoogleFonts.inter(
                        color: AppColors.emerald500.withValues(alpha: 0.50),
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Name + english
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          surahTitle(context, surah),
                          style: uiText(
                            context,
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (subtitleText.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitleText,
                            style: uiText(
                              context,
                              color: AppColors.emerald100.withValues(
                                alpha: 0.40,
                              ),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  // Type + verse count
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          surahType(context, surah),
                          style: uiText(
                            context,
                            color: AppColors.emerald200.withValues(alpha: 0.50),
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        context.l10n.ayatCount(surah.verses),
                        style: uiText(
                          context,
                          color: AppColors.emerald200.withValues(alpha: 0.50),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // Per-surah progress bar (only if started)
              if (sp != null) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: LinearProgressIndicator(
                          value: fraction.clamp(0.0, 1.0),
                          minHeight: 4,
                          backgroundColor: Colors.white.withValues(alpha: 0.08),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            fraction >= 1.0
                                ? AppColors.emerald400
                                : AppColors.emerald500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      context.l10n.surahProgressLine(
                        memorized,
                        totalAyat,
                        chunksCompleted,
                        totalChunks,
                      ),
                      style: uiText(
                        context,
                        color: AppColors.emerald100.withValues(alpha: 0.40),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
