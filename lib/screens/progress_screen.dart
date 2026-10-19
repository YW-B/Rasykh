import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/progress_repository.dart';
import '../data/quran_repository.dart';
import '../data/mutasawi_logic.dart';
import '../theme/app_theme.dart';
import '../theme/glass_widgets.dart';
import '../data/milestones.dart';
import '../widgets/achievement_card.dart';
import '../l10n/l10n.dart';
import 'mutasawi_session_screen.dart';
import 'privacy_policy_screen.dart';
import 'recall_challenge_screen.dart';
import 'stats_settings_screen.dart';

/// Progress / Stats dashboard — fully data‑driven from ProgressController.
class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final _progress = ProgressController();

  @override
  void initState() {
    super.initState();
    _progress.addListener(_rebuild);
  }

  @override
  void dispose() {
    _progress.removeListener(_rebuild);
    super.dispose();
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final stats = _progress.loadStats();
    final surahProgress = _progress.loadAllSurahProgress();
    final items = surahProgress.values.toList()
      ..sort((a, b) => a.surahNumber.compareTo(b.surahNumber));
    final needsRecall = _progress.chunksNeedingRecall();

    const totalQuranAyat = 6236;
    final percent = stats.totalAyatMemorized == 0
        ? 0.0
        : stats.totalAyatMemorized / totalQuranAyat;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          _buildStreakCard(stats),
          const SizedBox(height: 10),
          _buildDailyTarget(),
          const SizedBox(height: 16),
          _buildGlobalStats(stats, percent),
          const SizedBox(height: 16),
          if (needsRecall.isNotEmpty) ...[
            _buildNeedsRecall(needsRecall),
            const SizedBox(height: 16),
          ],
          if (items.isNotEmpty) ...[
            _buildSurahProgressHeader(),
            const SizedBox(height: 10),
            ...items.map(
              (p) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildSurahCard(p),
              ),
            ),
          ],
          if (items.isEmpty) _buildEmptyState(),
          const SizedBox(height: 16),
          if (_showDonations) ...[
            _buildSupportCard(),
            const SizedBox(height: 16),
          ],
          InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()),
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.privacy_tip,
                    color: AppColors.emerald100,
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    context.l10n.privacyPolicy,
                    style: uiText(
                      context,
                      color: AppColors.emerald100,
                      fontSize: 15,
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

  // ---- Header ----
  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.yourJourney,
                style: uiText(context, color: Colors.white, fontSize: 26),
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.consistencyKey,
                style: uiText(
                  context,
                  color: AppColors.emerald100.withValues(alpha: 0.50),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        GlassButton(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const StatsSettingsScreen()),
          ),
          padding: const EdgeInsets.all(10),
          child: Icon(
            Icons.settings_outlined,
            size: 20,
            color: AppColors.emerald100.withValues(alpha: 0.60),
          ),
        ),
      ],
    );
  }

  // ---- Streak Card ----
  Widget _buildStreakCard(ProgressStats stats) {
    final days = stats.streakDays;
    final subtitle = days == 0
        ? context.l10n.streakStartToday
        : context.l10n.streakKeepGoing;

    return GlassPanel(
      borderRadius: 24,
      padding: const EdgeInsets.all(24),
      child: Stack(
        children: [
          Positioned(
            bottom: -24,
            left: -24,
            right: -24,
            height: 60,
            child: CustomPaint(painter: _WavePainter()),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.amber500.withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.local_fire_department,
                      size: 20,
                      color: AppColors.amber400,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      context.l10n.currentStreak,
                      style: uiText(
                        context,
                        color: AppColors.emerald100,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  if (days > 0)
                    IconButton(
                      tooltip: context.l10n.shareProgress,
                      onPressed: () => showAchievementSheet(
                        context,
                        Milestone(MilestoneKind.streak, days),
                        celebrate: false,
                      ),
                      icon: const Icon(
                        Icons.ios_share_rounded,
                        size: 20,
                        color: AppColors.emerald400,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$days ',
                      style: GoogleFonts.amiri(
                        color: Colors.white,
                        fontSize: 44,
                      ),
                    ),
                    TextSpan(
                      text: context.l10n.daysWord(days),
                      style: uiText(
                        context,
                        color: AppColors.emerald200.withValues(alpha: 0.50),
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: uiText(
                  context,
                  color: AppColors.emerald100.withValues(alpha: 0.50),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---- Daily target ----
  Widget _buildDailyTarget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Icon(
            Icons.flag_outlined,
            size: 16,
            color: AppColors.emerald400.withValues(alpha: 0.60),
          ),
          const SizedBox(width: 6),
          Text(
            '${context.l10n.dailyTargetLabel}: ${context.l10n.ayatCount(_progress.dailyTargetAyat)}',
            style: uiText(
              context,
              color: AppColors.emerald200.withValues(alpha: 0.50),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // ---- Global Stats ----
  Widget _buildGlobalStats(ProgressStats stats, double percent) {
    return GlassPanel(
      borderRadius: 24,
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.totalAyatMemorized,
                  style: uiText(
                    context,
                    color: AppColors.emerald100,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${stats.totalAyatMemorized}',
                  style: GoogleFonts.amiri(color: Colors.white, fontSize: 40),
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.outOfQuranAyat,
                  style: uiText(
                    context,
                    color: AppColors.emerald100.withValues(alpha: 0.40),
                    fontSize: 12,
                  ),
                ),
                if (stats.totalAyatMemorized > 0)
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: AppColors.emerald400,
                    ),
                    onPressed: () => showAchievementSheet(
                      context,
                      Milestone(MilestoneKind.ayat, stats.totalAyatMemorized),
                      celebrate: false,
                    ),
                    icon: const Icon(Icons.ios_share_rounded, size: 16),
                    label: Text(
                      context.l10n.shareProgress,
                      style: uiText(
                        context,
                        color: AppColors.emerald400,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(
            width: 110,
            height: 110,
            child: CustomPaint(
              painter: _ProgressRingPainter(progress: percent.clamp(0.0, 1.0)),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${(percent * 100).toStringAsFixed(1)}%',
                      style: uiText(
                        context,
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      context.l10n.ofQuranCaps,
                      style: uiText(
                        context,
                        color: AppColors.emerald200.withValues(alpha: 0.50),
                        fontSize: 8,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---- Needs Recall ----
  Widget _buildNeedsRecall(List<ChunkProgress> chunks) {
    return GlassPanel(
      borderRadius: 24,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.psychology, size: 18, color: AppColors.amber400),
              const SizedBox(width: 8),
              Text(
                context.l10n.needsReview,
                style: uiText(
                  context,
                  color: AppColors.emerald100,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...chunks.map((cp) {
            final surah = QuranRepository().getSurah(cp.surahNumber);
            final name = surah != null
                ? surahTitle(context, surah)
                : context.l10n.surahN(cp.surahNumber);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: () {
                  if (surah == null) return;
                  final chunkList = buildChunks(surah.ayat);
                  if (cp.chunkIndex < chunkList.length) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => RecallChallengeScreen(
                          surah: surah,
                          chunk: chunkList[cp.chunkIndex],
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.05),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.amber500,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.amber500.withValues(alpha: 0.60),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.surahPartLine(
                                name,
                                cp.chunkIndex + 1,
                              ),
                              style: uiText(
                                context,
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              context.l10n.startRecall,
                              style: uiText(
                                context,
                                color: AppColors.emerald400,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: AppColors.emerald100.withValues(alpha: 0.30),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ---- Per-surah progress ----
  Widget _buildSurahProgressHeader() {
    return Text(
      context.l10n.perSurahProgressCaps,
      style: uiText(
        context,
        color: AppColors.emerald200.withValues(alpha: 0.40),
        fontSize: 11,
        letterSpacing: 2,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildSurahCard(SurahProgress p) {
    final surah = QuranRepository().getSurah(p.surahNumber);
    final name = surah != null
        ? surahTitle(context, surah)
        : context.l10n.surahN(p.surahNumber);
    final totalAyat = surah?.ayat.length ?? 1;
    final fraction = (p.totalAyatMemorized / totalAyat).clamp(0.0, 1.0);

    return GlassPanel(
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      child: InkWell(
        onTap: () {
          if (surah == null) return;
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => MutasawiSessionScreen(surah: surah),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: uiText(context, color: Colors.white, fontSize: 15),
                  ),
                ),
                Text(
                  '${(fraction * 100).toInt()}%',
                  style: uiText(
                    context,
                    color: AppColors.emerald400,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: fraction,
                minHeight: 4,
                backgroundColor: Colors.white.withValues(alpha: 0.08),
                valueColor: const AlwaysStoppedAnimation(AppColors.emerald500),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${context.l10n.memorizedLabel}: ${context.l10n.ayatCount(p.totalAyatMemorized)}  •  ${context.l10n.partsCompletedLabel}: ${p.chunksCompleted}',
              style: uiText(
                context,
                color: AppColors.emerald100.withValues(alpha: 0.40),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---- Empty state ----
  Widget _buildEmptyState() {
    return GlassPanel(
      borderRadius: 24,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        children: [
          Icon(
            Icons.menu_book_outlined,
            size: 48,
            color: AppColors.emerald100.withValues(alpha: 0.30),
          ),
          const SizedBox(height: 16),
          Text(
            context.l10n.emptyProgress,
            textAlign: TextAlign.center,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.50),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // ---- Support / Donation Card ----
  // Hidden for the first Play Store release (payments policy review risk).
  static const bool _showDonations = false;

  Widget _buildSupportCard() {
    return GlassPanel(
      borderRadius: 24,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.supportTitle,
            style: uiText(
              context,
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.l10n.supportBody,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.70),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),
          _donationRow(
            icon: Icons.account_balance,
            label: context.l10n.bankTransfer,
            value: '5330383000001966',
          ),
          const SizedBox(height: 10),
          _donationRow(
            icon: Icons.send,
            label: 'InstaPay',
            value: 'yehiawaleed@instapay',
          ),
          const SizedBox(height: 10),
          _donationRow(
            icon: Icons.language,
            label: 'PayPal',
            value: 'paypal.me/SepsM',
            isLink: true,
          ),
          const SizedBox(height: 16),
          Text(
            context.l10n.supportRoadmap,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.70),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _donationRow({
    required IconData icon,
    required String label,
    required String value,
    bool isLink = false,
  }) {
    return InkWell(
      onTap: () async {
        if (isLink) {
          final uri = Uri.parse('https://$value');
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        } else {
          await Clipboard.setData(ClipboardData(text: value));
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.copied(label)),
                duration: const Duration(seconds: 2),
              ),
            );
          }
        }
      },
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.emerald400),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: uiText(context, color: Colors.white, fontSize: 14),
                ),
                Text(
                  value,
                  textDirection: TextDirection.ltr,
                  style: uiText(
                    context,
                    color: AppColors.emerald100.withValues(alpha: 0.80),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---- Custom Painters ----

/// Decorative wave for the streak card.
class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.emerald500.withValues(alpha: 0.20)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, size.height * 0.5)
      ..quadraticBezierTo(
        size.width * 0.25,
        0,
        size.width * 0.5,
        size.height * 0.75,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.4,
        size.width,
        size.height * 0.25,
      )
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Circular progress ring for memorization percentage.
class _ProgressRingPainter extends CustomPainter {
  final double progress; // 0.0 to 1.0

  _ProgressRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    const strokeWidth = 8.0;

    final bgPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, bgPaint);

    final fgPaint = Paint()
      ..color = AppColors.emerald500
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      fgPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
