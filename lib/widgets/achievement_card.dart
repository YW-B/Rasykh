import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import '../services/share_service.dart';

import '../constants/urls.dart';
import '../data/milestones.dart';
import '../data/quran_repository.dart';
import '../data/surah_names.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';

const _gold = Color(0xFFE7C470);
const _goldDeep = Color(0xFFB8893B);

/// Logical size of the card; exported at 3x → 1080×1920 (Instagram Story).
const _cardSize = Size(360, 640);
const _exportPixelRatio = 3.0;

/// Opens the celebration sheet with a shareable card for [milestone].
Future<void> showAchievementSheet(
  BuildContext context,
  Milestone milestone, {
  bool celebrate = true,
}) {
  if (celebrate) HapticFeedback.mediumImpact();
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) =>
        _AchievementSheet(milestone: milestone, celebrate: celebrate),
  );
}

class _AchievementSheet extends StatefulWidget {
  final Milestone milestone;
  final bool celebrate;

  const _AchievementSheet({required this.milestone, required this.celebrate});

  @override
  State<_AchievementSheet> createState() => _AchievementSheetState();
}

class _AchievementSheetState extends State<_AchievementSheet> {
  final _cardKey = GlobalKey();
  bool _sharing = false;

  Future<void> _share() async {
    if (_sharing) return;
    setState(() => _sharing = true);
    final l = context.l10n;
    try {
      final boundary =
          _cardKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: _exportPixelRatio);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (data == null) return;
      await ShareService.shareImage(
        data.buffer.asUint8List(),
        fileName: 'rasykh_${widget.milestone.id.replaceAll(':', '_')}.png',
        text: '${l.shareMessage}\n${AppUrls.playStore}',
      );
    } on PlatformException {
      // Share sheet couldn't open; nothing useful to show the user.
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final maxCardHeight = MediaQuery.of(context).size.height * 0.56;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkerEmerald,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              if (widget.celebrate) ...[
                Text(
                  l.milestoneReached,
                  textAlign: TextAlign.center,
                  style: uiText(
                    context,
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
              ],
              Text(
                l.milestoneShareHint,
                textAlign: TextAlign.center,
                style: uiText(
                  context,
                  color: AppColors.emerald100.withValues(alpha: 0.65),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: maxCardHeight,
                child: FittedBox(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.45),
                          blurRadius: 30,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: RepaintBoundary(
                        key: _cardKey,
                        child: AchievementCard(milestone: widget.milestone),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: _sharing ? null : _share,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.emerald500,
                    foregroundColor: AppColors.darkerEmerald,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  icon: _sharing
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.ios_share_rounded),
                  label: Text(
                    l.shareCard,
                    style: uiText(
                      context,
                      color: AppColors.darkerEmerald,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  MaterialLocalizations.of(context).closeButtonLabel,
                  style: uiText(
                    context,
                    color: AppColors.emerald100.withValues(alpha: 0.70),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A 9:16 card celebrating one milestone, designed to be shared as an image.
class AchievementCard extends StatelessWidget {
  final Milestone milestone;

  const AchievementCard({super.key, required this.milestone});

  String get _emoji => switch (milestone.kind) {
    MilestoneKind.streak => '🔥',
    MilestoneKind.ayat => '📖',
    MilestoneKind.surah => '🌟',
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = DateFormat.yMMMMd(locale).format(DateTime.now());
    // وَلَقَدْ يَسَّرْنَا الْقُرْآنَ لِلذِّكْرِ فَهَلْ مِن مُّدَّكِرٍ — Al-Qamar 54:17
    final ayah = QuranRepository().getAyah(54, 17)?.arabic;

    final caption = switch (milestone.kind) {
      MilestoneKind.streak => l.cardStreakCaption,
      MilestoneKind.ayat => l.cardAyatCaption,
      MilestoneKind.surah => l.cardSurahCaption,
    };

    return SizedBox.fromSize(
      size: _cardSize,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF075E47),
              AppColors.deepEmerald,
              Color(0xFF01160F),
            ],
            stops: [0, 0.45, 1],
          ),
        ),
        child: Stack(
          children: [
            const Positioned.fill(
              child: CustomPaint(painter: _StarPatternPainter()),
            ),
            // Soft golden glow behind the medallion.
            Positioned(
              top: 120,
              left: 30,
              right: 30,
              height: 300,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      _gold.withValues(alpha: 0.22),
                      _gold.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
              child: Column(
                children: [
                  Text(
                    'راسخ',
                    textDirection: TextDirection.rtl,
                    style: GoogleFonts.amiri(
                      color: _gold,
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                  Text(
                    'RASYKH',
                    style: GoogleFonts.inter(
                      color: AppColors.emerald200.withValues(alpha: 0.65),
                      fontSize: 10,
                      letterSpacing: 6,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(flex: 3),
                  _Medallion(emoji: _emoji),
                  const SizedBox(height: 22),
                  ..._headline(context),
                  const SizedBox(height: 10),
                  Text(
                    caption,
                    textAlign: TextAlign.center,
                    style: uiText(
                      context,
                      color: AppColors.emerald100.withValues(alpha: 0.85),
                      fontSize: 15,
                      height: 1.4,
                    ),
                  ),
                  const Spacer(flex: 2),
                  const _Ornament(),
                  const SizedBox(height: 14),
                  if (ayah != null) ...[
                    Text(
                      '﴿ $ayah ﴾',
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: GoogleFonts.amiri(
                        color: Colors.white.withValues(alpha: 0.92),
                        fontSize: 19,
                        height: 1.8,
                      ),
                    ),
                    Text(
                      'سورة القمر · ١٧',
                      textDirection: TextDirection.rtl,
                      style: GoogleFonts.amiri(
                        color: _gold.withValues(alpha: 0.75),
                        fontSize: 12,
                      ),
                    ),
                  ],
                  const Spacer(flex: 2),
                  Text(
                    l.cardFooter,
                    style: uiText(
                      context,
                      color: _gold,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    date,
                    style: uiText(
                      context,
                      color: AppColors.emerald100.withValues(alpha: 0.45),
                      fontSize: 11,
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

  List<Widget> _headline(BuildContext context) {
    final l = context.l10n;
    if (milestone.kind == MilestoneKind.surah) {
      final name =
          SurahSearchNames.arabic[milestone.value] ?? '${milestone.value}';
      return [
        Text(
          'سورة $name',
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          style: GoogleFonts.amiri(
            color: Colors.white,
            fontSize: 44,
            fontWeight: FontWeight.w700,
            height: 1.3,
          ),
        ),
      ];
    }
    final n = milestone.value;
    final unit = milestone.kind == MilestoneKind.streak
        ? l.daysWord(n)
        : l.ayatWord(n);
    return [
      Text(
        NumberFormat.decimalPattern(
          Localizations.localeOf(context).toLanguageTag(),
        ).format(n),
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 88,
          fontWeight: FontWeight.w800,
          height: 1,
          letterSpacing: -2,
        ),
      ),
      const SizedBox(height: 6),
      Text(
        unit,
        style: uiText(
          context,
          color: _gold,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    ];
  }
}

class _Medallion extends StatelessWidget {
  final String emoji;

  const _Medallion({required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      height: 132,
      padding: const EdgeInsets.all(3),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(
          colors: [_gold, _goldDeep, _gold, _goldDeep, _gold],
        ),
      ),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [const Color(0xFF0B6B50), AppColors.darkerEmerald],
          ),
          border: Border.all(color: _gold.withValues(alpha: 0.25), width: 6),
        ),
        child: Text(emoji, style: const TextStyle(fontSize: 58)),
      ),
    );
  }
}

/// A thin gold rule with a diamond in the middle.
class _Ornament extends StatelessWidget {
  const _Ornament();

  @override
  Widget build(BuildContext context) {
    Widget line(bool fadeLeft) => Expanded(
      child: Container(
        height: 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: fadeLeft
                ? [_gold.withValues(alpha: 0), _gold.withValues(alpha: 0.6)]
                : [_gold.withValues(alpha: 0.6), _gold.withValues(alpha: 0)],
          ),
        ),
      ),
    );
    return Row(
      textDirection: TextDirection.ltr,
      children: [
        line(true),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Transform.rotate(
            angle: math.pi / 4,
            child: Container(width: 7, height: 7, color: _gold),
          ),
        ),
        line(false),
      ],
    );
  }
}

/// Faint tiling of eight-pointed stars, a classic Islamic geometric motif.
class _StarPatternPainter extends CustomPainter {
  const _StarPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = _gold.withValues(alpha: 0.07);
    const step = 60.0;
    const r = 16.0;
    for (double y = 0; y <= size.height + step; y += step) {
      final offsetX = ((y / step).round().isOdd) ? step / 2 : 0.0;
      for (double x = -step; x <= size.width + step; x += step) {
        final c = Offset(x + offsetX, y);
        for (final angle in const [0.0, math.pi / 4]) {
          canvas.save();
          canvas.translate(c.dx, c.dy);
          canvas.rotate(angle);
          canvas.drawRect(
            Rect.fromCenter(center: Offset.zero, width: r * 2, height: r * 2),
            paint,
          );
          canvas.restore();
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
