import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/quran_repository.dart';
import '../data/mutasawi_logic.dart';
import '../data/progress_repository.dart';
import '../data/reading_prefs.dart';
import '../data/tarmeez_repository.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/glass_widgets.dart';
import '../widgets/ambient_background.dart';
import '../widgets/ayah_repeat_button.dart';
import '../widgets/surah_audio_player.dart';
import '../widgets/tarmeez_chain.dart';
import '../widgets/weak_joins_card.dart';
import 'known_surahs_screen.dart';
import 'recall_challenge_screen.dart';

//Mutasawi session screen

/// Default repetition target per ayah.
const int kRepetitionTarget = 20;

/// Phases of the Mutasawi session within a single chunk.
enum SessionPhase {
  section1,
  linkSection1,
  section2,
  linkSection2,
  section3,
  linkAll,
  complete,
}

/// Full-screen Mutasawi memorization session for one Surah.
///
/// Flow:  Chunk picker → Overview (3 sections) → Drill → Link → Complete
class MutasawiSessionScreen extends StatefulWidget {
  final Surah surah;

  const MutasawiSessionScreen({super.key, required this.surah});

  @override
  State<MutasawiSessionScreen> createState() => _MutasawiSessionScreenState();
}

class _MutasawiSessionScreenState extends State<MutasawiSessionScreen> {
  late final List<MemorizationChunk> _chunks;

  // null → chunk picker is shown.  non-null → session is active.
  MemorizationChunk? _activeChunk;
  List<List<Ayah>> _sections = [];
  SessionPhase _phase = SessionPhase.section1;
  List<List<int>> _reps = [];
  int _currentAyahIndex = 0;
  bool _isDrilling = false;

  /// True while the user presses and holds the ayah to peek at hidden text.
  bool _peeking = false;

  @override
  void initState() {
    super.initState();
    _chunks = buildChunks(widget.surah.ayat);

    final pc = ProgressController();
    debugPrint(
      '[Mutasawi] init for surah ${widget.surah.number}, '
      'chunks=${_chunks.length}',
    );
    debugPrint('[Mutasawi] lastPosition = ${pc.loadLastPosition()}');

    // Auto-select if only one chunk — restore saved state if available.
    if (_chunks.length == 1) {
      final saved = pc.loadChunkProgress(
        widget.surah.number,
        _chunks.first.index,
      );
      final lastPos = pc.loadLastPosition();
      debugPrint('[Mutasawi] auto-select chunk 0, saved=$saved');
      _initChunk(_chunks.first, saved: saved, lastPos: lastPos);
    }
  }

  /// Set up internal state for a chunk, optionally restoring from saved state.
  void _initChunk(
    MemorizationChunk chunk, {
    ChunkProgress? saved,
    LastPosition? lastPos,
  }) {
    _activeChunk = chunk;
    _sections = splitIntoThreeSections(chunk.ayat);
    _reps = _sections.map((s) => List.filled(s.length, 0)).toList();
    _phase = SessionPhase.section1;
    _currentAyahIndex = 0;
    _isDrilling = false;

    // Restore completed sections from saved chunk progress.
    if (saved != null) {
      final completed = saved.completedSections.clamp(0, 3);

      // Mark completed sections' reps as done so they show 100%.
      for (int s = 0; s < completed && s < _sections.length; s++) {
        for (int a = 0; a < _reps[s].length; a++) {
          _reps[s][a] = kRepetitionTarget;
        }
      }

      // Set phase to the next incomplete section.
      if (completed >= 1) _phase = SessionPhase.section2;
      if (completed >= 2) _phase = SessionPhase.section3;

      // Restore taps from a drill that was left mid-section.
      final savedReps = saved.sectionReps;
      if (!saved.completedMemorization &&
          savedReps != null &&
          savedReps.length == _sections.length) {
        for (int s = 0; s < _sections.length; s++) {
          if (savedReps[s].length != _reps[s].length) continue;
          for (int a = 0; a < _reps[s].length; a++) {
            _reps[s][a] = math.max(
              _reps[s][a],
              savedReps[s][a].clamp(0, kRepetitionTarget),
            );
          }
        }
      }

      // If chunk fully completed, jump to complete phase.
      if (saved.completedMemorization) {
        if (completed >= 3) {
          for (int s = 0; s < _sections.length; s++) {
            for (int a = 0; a < _reps[s].length; a++) {
              _reps[s][a] = kRepetitionTarget;
            }
          }
        }
        _phase = SessionPhase.complete;
      }
    }

    // If we have a lastPosition inside this chunk, position the drill there.
    if (lastPos != null &&
        lastPos.surahNumber == widget.surah.number &&
        lastPos.chunkIndex == chunk.index &&
        _phase != SessionPhase.complete) {
      final flatAyat = chunk.ayat;
      final idx = flatAyat.indexWhere((a) => a.number == lastPos.ayahNumber);
      if (idx != -1) {
        // Map flat index to section + index within section.
        int remaining = idx;
        for (int s = 0; s < _sections.length; s++) {
          if (remaining < _sections[s].length) {
            // Only reposition if this section is unlocked (not yet completed).
            final sectionPhase = SessionPhase.values[s * 2];
            if (_phase.index <= sectionPhase.index) {
              _phase = sectionPhase;
              _currentAyahIndex = remaining;
            }
            break;
          } else {
            remaining -= _sections[s].length;
          }
        }
      }
    }
  }

  /// Called when user explicitly taps a chunk card — loads saved state.
  Future<void> _selectChunk(MemorizationChunk chunk) async {
    final pc = ProgressController();
    final savedChunk = pc.loadChunkProgress(widget.surah.number, chunk.index);
    final lastPos = pc.loadLastPosition();

    debugPrint(
      '[Mutasawi] selectChunk ${chunk.index} for surah '
      '${widget.surah.number}, saved=$savedChunk, lastPos=$lastPos',
    );

    setState(() {
      _initChunk(chunk, saved: savedChunk, lastPos: lastPos);
    });

    // Only set initial lastPosition if there's no existing position for
    // this chunk (first time ever).
    if (chunk.ayat.isNotEmpty &&
        (lastPos == null ||
            lastPos.surahNumber != widget.surah.number ||
            lastPos.chunkIndex != chunk.index)) {
      await pc.saveLastPosition(
        LastPosition(
          surahNumber: widget.surah.number,
          chunkIndex: chunk.index,
          ayahNumber: chunk.ayat.first.number,
        ),
      );
    }
  }

  void _backToChunkPicker() {
    setState(() {
      _activeChunk = null;
      _sections = [];
      _reps = [];
      _phase = SessionPhase.section1;
      _currentAyahIndex = 0;
      _isDrilling = false;
    });
  }

  // ---- Helpers ----

  String _rangeLabel(List<Ayah> ayat) => ayat.isEmpty
      ? context.l10n.emptyRange
      : context.l10n.ayahRange(ayat.first.number, ayat.last.number);

  int get _activeSectionIndex {
    switch (_phase) {
      case SessionPhase.section1:
      case SessionPhase.linkSection1:
        return 0;
      case SessionPhase.section2:
      case SessionPhase.linkSection2:
        return 1;
      case SessionPhase.section3:
      case SessionPhase.linkAll:
      case SessionPhase.complete:
        return 2;
    }
  }

  bool _isSectionUnlocked(int sectionIndex) {
    switch (sectionIndex) {
      case 0:
        return true;
      case 1:
        return _phase.index >= SessionPhase.section2.index;
      case 2:
        return _phase.index >= SessionPhase.section3.index;
      default:
        return false;
    }
  }

  bool _isSectionComplete(int sectionIndex) {
    if (!_isSectionUnlocked(sectionIndex)) return false;
    if (_sections[sectionIndex].isEmpty) return true;
    return _reps[sectionIndex].every((r) => r >= kRepetitionTarget);
  }

  double _sectionProgress(int sectionIndex) {
    final section = _sections[sectionIndex];
    if (section.isEmpty) return 1.0;
    final total = section.length * kRepetitionTarget;
    final done = _reps[sectionIndex].fold<int>(
      0,
      (sum, r) => sum + r.clamp(0, kRepetitionTarget),
    );
    return done / total;
  }

  bool get _isLinkPhase =>
      _phase == SessionPhase.linkSection1 ||
      _phase == SessionPhase.linkSection2 ||
      _phase == SessionPhase.linkAll;

  String get _linkLabel {
    switch (_phase) {
      case SessionPhase.linkSection1:
        return context.l10n.linkSection1;
      case SessionPhase.linkSection2:
        return context.l10n.linkSections12;
      case SessionPhase.linkAll:
        return context.l10n.linkAllSections;
      default:
        return '';
    }
  }

  int _computeCompletedSections() {
    int count = 0;
    for (int i = 0; i < _sections.length; i++) {
      if (_isSectionComplete(i)) count++;
    }
    return count;
  }

  /// Advance to the next session phase. Handles chunk completion.
  void _advancePhase() {
    setState(() {
      final nextIndex = _phase.index + 1;
      if (nextIndex < SessionPhase.values.length) {
        _phase = SessionPhase.values[nextIndex];
        _currentAyahIndex = 0;
        _isDrilling = false;
      }
    });

    // If we just entered the complete phase, mark the chunk as done.
    if (_phase == SessionPhase.complete && _activeChunk != null) {
      final currentIdx = _activeChunk!.index;
      final hasNext = currentIdx + 1 < _chunks.length;
      final nextChunk = hasNext ? _chunks[currentIdx + 1] : null;

      // Last ayah number of this chunk.
      final lastAyah = _activeChunk!.ayat.isNotEmpty
          ? _activeChunk!.ayat.last.number
          : 0;

      ProgressController().markChunkCompleted(
        surahNumber: widget.surah.number,
        chunkIndex: currentIdx,
        ayatCount: _activeChunk!.ayat.length,
        lastAyahNumber: lastAyah,
        nextChunkIndex: nextChunk?.index,
        nextChunkFirstAyah: nextChunk != null && nextChunk.ayat.isNotEmpty
            ? nextChunk.ayat.first.number
            : null,
      );
    }
  }

  Future<void> _incrementRep() async {
    final chunk = _activeChunk;
    if (chunk == null) return;

    final si = _activeSectionIndex;

    // Increment the rep counter.
    setState(() {
      _reps[si][_currentAyahIndex]++;
    });

    // Save position + chunk progress at the CURRENT ayah before any
    // phase change.
    final currentAyah = _sections[si][_currentAyahIndex];
    final completedSections = _computeCompletedSections();
    final pc = ProgressController();

    await pc.saveDrillState(
      surahNumber: widget.surah.number,
      chunkIndex: chunk.index,
      ayatCount: chunk.ayat.length,
      lastAyahNumber: currentAyah.number,
      completedSections: completedSections,
      sectionReps: _reps,
    );

    await pc.saveLastPosition(
      LastPosition(
        surahNumber: widget.surah.number,
        chunkIndex: chunk.index,
        ayahNumber: currentAyah.number,
      ),
    );

    // Check if this ayah is now done.
    if (_reps[si][_currentAyahIndex] >= kRepetitionTarget) {
      if (_currentAyahIndex < _sections[si].length - 1) {
        // Move to next ayah within the section.
        setState(() {
          _currentAyahIndex++;
        });
        // Save position at the NEW ayah.
        final nextAyah = _sections[si][_currentAyahIndex];
        await pc.saveLastPosition(
          LastPosition(
            surahNumber: widget.surah.number,
            chunkIndex: chunk.index,
            ayahNumber: nextAyah.number,
          ),
        );
      } else {
        // Section finished → advance phase.
        _advancePhase();
      }
    }
  }

  void _startDrilling(int sectionIndex) {
    if (!_isSectionUnlocked(sectionIndex)) return;
    if (_isSectionComplete(sectionIndex)) return;
    setState(() {
      _isDrilling = true;
      _currentAyahIndex = _reps[sectionIndex]
          .indexWhere((r) => r < kRepetitionTarget)
          .clamp(0, _sections[sectionIndex].length - 1);
    });
    // Save position when user starts drilling.
    if (_activeChunk != null) {
      final ayah = _sections[sectionIndex][_currentAyahIndex];
      ProgressController().saveLastPosition(
        LastPosition(
          surahNumber: widget.surah.number,
          chunkIndex: _activeChunk!.index,
          ayahNumber: ayah.number,
        ),
      );
    }
  }

  // ---- Build ----

  @override
  Widget build(BuildContext context) {
    late final Widget content;

    if (_activeChunk == null) {
      content = _buildChunkPicker();
    } else if (_phase == SessionPhase.complete) {
      content = _buildComplete();
    } else if (_isLinkPhase) {
      content = _buildLinkStep();
    } else if (_isDrilling) {
      content = _buildDrill();
    } else {
      content = _buildOverview();
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const AmbientBackground(),
          SafeArea(bottom: false, child: content),
        ],
      ),
    );
  }

  // ---- App Bar ----
  Widget _buildAppBar({required String title, VoidCallback? onBack}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Row(
        children: [
          GlassButton(
            onTap:
                onBack ??
                () {
                  if (_isDrilling) {
                    setState(() => _isDrilling = false);
                  } else if (_activeChunk != null && _chunks.length > 1) {
                    _backToChunkPicker();
                  } else {
                    Navigator.of(context).pop();
                  }
                },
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
              title,
              style: uiText(
                context,
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // CHUNK PICKER
  // ===========================================================================
  Widget _buildChunkPicker() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAppBar(
            title: surahTitle(context, widget.surah),
            onBack: () => Navigator.of(context).pop(),
          ),
          const SizedBox(height: 8),
          Text(
            context.l10n.chooseAPartCaps,
            style: uiText(
              context,
              color: AppColors.emerald200.withValues(alpha: 0.50),
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            context.l10n.partsSummary(widget.surah.ayat.length, _chunks.length),
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.40),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              itemCount: _chunks.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) => _buildChunkCard(_chunks[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChunkCard(MemorizationChunk chunk) {
    final completed = ProgressController().isChunkCompleted(
      widget.surah.number,
      chunk.index,
    );
    final recallDone = ProgressController().isRecallCompleted(
      widget.surah.number,
      chunk.index,
    );
    return GlassPanel(
      borderRadius: 16,
      padding: const EdgeInsets.all(18),
      child: InkWell(
        onTap: () => _selectChunk(chunk),
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: completed
                    ? AppColors.emerald400.withValues(alpha: 0.15)
                    : AppColors.emerald500.withValues(alpha: 0.10),
                border: Border.all(
                  color: completed
                      ? AppColors.emerald400.withValues(alpha: 0.40)
                      : AppColors.emerald500.withValues(alpha: 0.25),
                ),
              ),
              alignment: Alignment.center,
              child: completed
                  ? const Icon(
                      Icons.check,
                      size: 20,
                      color: AppColors.emerald400,
                    )
                  : Text(
                      '${chunk.index + 1}',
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
                    context.l10n.partN(chunk.index + 1),
                    style: uiText(
                      context,
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        '${_rangeLabel(chunk.ayat)} • ${context.l10n.ayatCount(chunk.ayat.length)}',
                        style: uiText(
                          context,
                          color: AppColors.emerald100.withValues(alpha: 0.40),
                          fontSize: 12,
                        ),
                      ),
                      if (recallDone) ...[
                        const SizedBox(width: 6),
                        Icon(
                          Icons.psychology,
                          size: 12,
                          color: AppColors.emerald400.withValues(alpha: 0.70),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          context.l10n.recallDone,
                          style: uiText(
                            context,
                            color: AppColors.emerald400.withValues(alpha: 0.70),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              completed ? Icons.replay : Icons.chevron_right,
              size: 20,
              color: AppColors.emerald100.withValues(alpha: 0.40),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // OVERVIEW — 3 section cards for the active chunk
  // ===========================================================================
  Widget _buildOverview() {
    final chunk = _activeChunk!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAppBar(title: surahTitle(context, widget.surah)),
          const SizedBox(height: 8),
          Text(
            '${context.l10n.mutasawiMethodCaps} — ${_rangeLabel(chunk.ayat)}',
            style: uiText(
              context,
              color: AppColors.emerald200.withValues(alpha: 0.50),
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${context.l10n.ayatCount(chunk.ayat.length)} ${context.l10n.splitIntoThree}',
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.40),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),
          SurahAudioPlayer(surahNumber: widget.surah.number),
          const SizedBox(height: 24),
          Expanded(
            child: ListView(
              children: [
                for (int i = 0; i < 3; i++) ...[
                  _buildSectionCard(i),
                  const SizedBox(height: 14),
                ],
                _buildTarmeezCard(),
                const SizedBox(height: 14),
                WeakJoinsCard(
                  surahNumber: widget.surah.number,
                  ayat: chunk.ayat,
                ),
                if (!ProgressController().isChunkCompleted(
                  widget.surah.number,
                  chunk.index,
                ))
                  TextButton.icon(
                    onPressed: () => _markPartKnown(chunk),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.emerald400,
                    ),
                    icon: const Icon(Icons.done_all, size: 18),
                    label: Text(
                      context.l10n.knownPart,
                      style: uiText(
                        context,
                        color: AppColors.emerald400,
                        fontSize: 13,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  // I manually edited Line 620 to 623 to add the SurahAudioPlayer widget

  /// Sends a part the user already memorized straight to review.
  Future<void> _markPartKnown(MemorizationChunk chunk) async {
    final messenger = ScaffoldMessenger.of(context);
    final l = context.l10n;
    final pc = ProgressController();
    final previous = await pc.markKnown([knownPart(widget.surah, chunk)]);
    messenger.showSnackBar(
      SnackBar(
        content: Text(l.knownAdded),
        action: SnackBarAction(
          label: l.undo,
          onPressed: () async {
            await pc.undoKnown(previous);
            if (mounted) setState(() {});
          },
        ),
      ),
    );
    if (!mounted) return;
    if (_chunks.length > 1) {
      _backToChunkPicker();
    } else {
      Navigator.of(context).pop();
    }
  }

  Widget _buildSectionCard(int index) {
    final section = _sections[index];
    final unlocked = _isSectionUnlocked(index);
    final complete = _isSectionComplete(index);
    final progress = _sectionProgress(index);

    final isActive =
        index == _activeSectionIndex &&
        !_isLinkPhase &&
        _phase != SessionPhase.complete;

    final rangeLabel = _rangeLabel(section);

    return GlassPanel(
      borderRadius: 20,
      borderColor: isActive
          ? AppColors.emerald500.withValues(alpha: 0.40)
          : null,
      padding: const EdgeInsets.all(20),
      child: InkWell(
        onTap: unlocked && !complete ? () => _startDrilling(index) : null,
        borderRadius: BorderRadius.circular(20),
        child: Opacity(
          opacity: unlocked ? 1.0 : 0.45,
          child: Row(
            children: [
              SizedBox(
                width: 56,
                height: 56,
                child: CustomPaint(
                  painter: _MiniRingPainter(
                    progress: progress,
                    color: complete
                        ? AppColors.emerald400
                        : AppColors.emerald500,
                  ),
                  child: Center(
                    child: complete
                        ? const Icon(
                            Icons.check,
                            size: 22,
                            color: AppColors.emerald400,
                          )
                        : Text(
                            '${(progress * 100).toInt()}%',
                            style: uiText(
                              context,
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.sectionN(index + 1),
                      style: uiText(
                        context,
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rangeLabel,
                      style: uiText(
                        context,
                        color: AppColors.emerald100.withValues(alpha: 0.50),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              if (!unlocked)
                Icon(
                  Icons.lock_outline,
                  size: 20,
                  color: AppColors.emerald100.withValues(alpha: 0.30),
                )
              else if (!complete)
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

  Widget _buildTarmeezCard() {
    final chunk = _activeChunk!;
    final repo = TarmeezRepository();
    final preview = chunk.ayat
        .take(5)
        .map((a) => repo.emojiFor(widget.surah.number, a.number))
        .whereType<String>()
        .join(' ');

    return GlassPanel(
      borderRadius: 20,
      padding: const EdgeInsets.all(20),
      child: InkWell(
        onTap: () => showTarmeezChain(
          context,
          surahNumber: widget.surah.number,
          chunkIndex: chunk.index,
          sections: _sections,
        ),
        borderRadius: BorderRadius.circular(20),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.amber500.withValues(alpha: 0.12),
                border: Border.all(
                  color: AppColors.amber400.withValues(alpha: 0.35),
                ),
              ),
              child: const Icon(
                Icons.auto_awesome,
                size: 24,
                color: AppColors.amber400,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.tarmeezTitle,
                    style: uiText(
                      context,
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    preview.isEmpty
                        ? context.l10n.tarmeezPartEmojis(chunk.index + 1)
                        : preview,
                    textDirection: TextDirection.rtl,
                    overflow: TextOverflow.ellipsis,
                    style: uiText(
                      context,
                      color: AppColors.emerald100.withValues(alpha: 0.50),
                      fontSize: 13,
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
    );
  }

  // ===========================================================================
  // DRILL — current ayah + repetition counter
  // ===========================================================================
  Widget _buildDrill() {
    final si = _activeSectionIndex;
    final ayah = _sections[si][_currentAyahIndex];
    final reps = _reps[si][_currentAyahIndex];
    final progress = reps / kRepetitionTarget;
    final tarmeez = TarmeezRepository().emojiFor(
      widget.surah.number,
      ayah.number,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        children: [
          _buildAppBar(title: context.l10n.drillTitle(si + 1, ayah.number)),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  SurahAudioPlayer(surahNumber: widget.surah.number),
                  const SizedBox(height: 24),

                  // Ayah card — full, first-letter hints or hidden.
                  ListenableBuilder(
                    listenable: ReadingPrefs(),
                    builder: (context, _) => _buildAyahCard(ayah, reps),
                  ),
                  const SizedBox(height: 8),
                  AyahRepeatButton(
                    surahNumber: widget.surah.number,
                    ayahNumber: ayah.number,
                  ),

                  const SizedBox(height: 16),

                  // Repetition counter ring
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: CustomPaint(
                      painter: _MiniRingPainter(
                        progress: progress.clamp(0.0, 1.0),
                        color: AppColors.emerald500,
                        strokeWidth: 6,
                      ),
                      child: Center(
                        child: Text(
                          '$reps / $kRepetitionTarget',
                          style: uiText(
                            context,
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Tap button
                  GestureDetector(
                    onTap: _incrementRep,
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.emerald500,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.emerald500.withValues(alpha: 0.40),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.add,
                        size: 32,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  Text(
                    context.l10n.tapHint,
                    textAlign: TextAlign.center,
                    style: uiText(
                      context,
                      color: AppColors.emerald100.withValues(alpha: 0.40),
                      fontSize: 13,
                    ),
                  ),
                  if (tarmeez != null) ...[
                    const SizedBox(height: 24),
                    Text(
                      context.l10n.tarmeezCue,
                      style: uiText(
                        context,
                        color: AppColors.amber400.withValues(alpha: 0.70),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TarmeezBox(
                      emoji: tarmeez,
                      ayahNumber: ayah.number,
                      size: 72,
                    ),
                  ],
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  HideMode _effectiveHideMode(int reps) {
    final mode = ReadingPrefs().hideMode;
    if (mode != HideMode.auto) return mode;
    if (reps < 10) return HideMode.full;
    if (reps < 15) return HideMode.hints;
    return HideMode.hidden;
  }

  Widget _buildAyahCard(Ayah ayah, int reps) {
    final prefs = ReadingPrefs();
    final shown = _peeking ? HideMode.full : _effectiveHideMode(reps);
    final style = prefs.quranStyle(32);
    final l = context.l10n;

    late final Widget body;
    switch (shown) {
      case HideMode.full:
      case HideMode.auto:
        body = Text(
          ayah.arabic,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: style,
        );
      case HideMode.hints:
        body = Text(
          firstLetterHints(ayah.arabic),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: style.copyWith(color: style.color!.withValues(alpha: 0.75)),
        );
      case HideMode.hidden:
        final words = ayah.arabic
            .split(RegExp(r'\s+'))
            .where((w) => w.isNotEmpty)
            .toList();
        final shownWords = words.take(60).toList();
        body = Wrap(
          textDirection: TextDirection.rtl,
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 14,
          children: [
            for (final w in shownWords)
              Container(
                width: (w.length * 7.0).clamp(14.0, 64.0) * prefs.quranScale,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            if (words.length > shownWords.length)
              Text(
                '+${words.length - shownWords.length}',
                style: uiText(
                  context,
                  color: AppColors.emerald100.withValues(alpha: 0.40),
                  fontSize: 12,
                ),
              ),
          ],
        );
    }

    final modes = [
      (HideMode.auto, l.hideModeAuto),
      (HideMode.full, l.hideModeFull),
      (HideMode.hints, l.hideModeHints),
      (HideMode.hidden, l.hideModeHidden),
    ];

    return Column(
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (mode, label) in modes)
              ChoiceChip(
                label: Text(
                  label,
                  style: uiText(
                    context,
                    fontSize: 12,
                    color: prefs.hideMode == mode
                        ? AppColors.darkerEmerald
                        : AppColors.emerald100.withValues(alpha: 0.75),
                  ),
                ),
                selected: prefs.hideMode == mode,
                showCheckmark: false,
                selectedColor: AppColors.emerald400,
                backgroundColor: Colors.white.withValues(alpha: 0.05),
                side: BorderSide(color: Colors.white.withValues(alpha: 0.10)),
                onSelected: (_) => prefs.setHideMode(mode),
              ),
          ],
        ),
        const SizedBox(height: 14),
        GestureDetector(
          onLongPressStart: (_) => setState(() => _peeking = true),
          onLongPressEnd: (_) => setState(() => _peeking = false),
          child: GlassPanel(
            borderRadius: 24,
            padding: const EdgeInsets.all(28),
            child: SizedBox(width: double.infinity, child: body),
          ),
        ),
        if (shown == HideMode.hints || shown == HideMode.hidden) ...[
          const SizedBox(height: 10),
          Text(
            l.hideHint,
            textAlign: TextAlign.center,
            style: uiText(
              context,
              color: AppColors.amber400.withValues(alpha: 0.75),
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }

  // ===========================================================================
  // LINK STEP
  // ===========================================================================
  Widget _buildLinkStep() {
    final linked = [
      for (int s = 0; s <= _activeSectionIndex; s++) ..._sections[s],
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        children: [
          _buildAppBar(title: surahTitle(context, widget.surah)),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100, top: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.emerald500.withValues(alpha: 0.15),
                        border: Border.all(
                          color: AppColors.emerald500.withValues(alpha: 0.30),
                        ),
                      ),
                      child: const Icon(
                        Icons.link,
                        size: 44,
                        color: AppColors.emerald400,
                      ),
                    ),

                    const SizedBox(height: 28),

                    Text(
                      _linkLabel,
                      textAlign: TextAlign.center,
                      style: uiText(context, color: Colors.white, fontSize: 22),
                    ),

                    const SizedBox(height: 12),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        context.l10n.linkInstructions,
                        textAlign: TextAlign.center,
                        style: uiText(
                          context,
                          color: AppColors.emerald100.withValues(alpha: 0.50),
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                    WeakJoinsCard(
                      surahNumber: widget.surah.number,
                      ayat: linked,
                    ),
                    const SizedBox(height: 24),

                    GestureDetector(
                      onTap: _advancePhase,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.emerald500,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.emerald500.withValues(
                                alpha: 0.40,
                              ),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Text(
                          context.l10n.completeAndContinue,
                          style: uiText(
                            context,
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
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

  // ===========================================================================
  // COMPLETE — chunk finished
  // ===========================================================================
  Widget _buildComplete() {
    final chunk = _activeChunk!;
    final hasMoreChunks = _chunks.length > 1;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        children: [
          _buildAppBar(
            title: surahTitle(context, widget.surah),
            onBack: () => Navigator.of(context).pop(),
          ),
          const Spacer(),

          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.emerald500.withValues(alpha: 0.15),
              border: Border.all(
                color: AppColors.emerald400.withValues(alpha: 0.40),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.emerald500.withValues(alpha: 0.30),
                  blurRadius: 40,
                ),
              ],
            ),
            child: const Icon(
              Icons.check_circle_outline,
              size: 56,
              color: AppColors.emerald400,
            ),
          ),

          const SizedBox(height: 28),

          Text(
            context.l10n.partComplete,
            style: uiText(context, color: Colors.white, fontSize: 24),
          ),
          const SizedBox(height: 8),
          Text(
            '${surahTitle(context, widget.surah)} — ${_rangeLabel(chunk.ayat)}\n${context.l10n.allSectionsLinked}',
            textAlign: TextAlign.center,
            style: uiText(
              context,
              color: AppColors.emerald100.withValues(alpha: 0.50),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 36),

          if (hasMoreChunks)
            GestureDetector(
              onTap: _backToChunkPicker,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: AppColors.emerald500,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  context.l10n.nextPart,
                  style: uiText(
                    context,
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          if (hasMoreChunks) const SizedBox(height: 16),

          GestureDetector(
            onTap: () {
              setState(() {
                _initChunk(_activeChunk!);
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.emerald500.withValues(alpha: 0.40),
                ),
              ),
              child: Text(
                context.l10n.repeatMutasawi,
                style: uiText(
                  context,
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                color: hasMoreChunks
                    ? Colors.transparent
                    : AppColors.emerald500,
                borderRadius: BorderRadius.circular(16),
                border: hasMoreChunks
                    ? Border.all(
                        color: AppColors.emerald500.withValues(alpha: 0.40),
                      )
                    : null,
              ),
              child: Text(
                context.l10n.backToSurahs,
                style: uiText(
                  context,
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: hasMoreChunks ? FontWeight.w400 : FontWeight.w600,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Recall challenge button
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      RecallChallengeScreen(surah: widget.surah, chunk: chunk),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.emerald400.withValues(alpha: 0.40),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.psychology,
                    size: 18,
                    color: AppColors.emerald400.withValues(alpha: 0.80),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.startRecallChallenge,
                    style: uiText(
                      context,
                      color: AppColors.emerald400,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Small progress ring painter
// ---------------------------------------------------------------------------
class _MiniRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double strokeWidth;

  _MiniRingPainter({
    required this.progress,
    required this.color,
    this.strokeWidth = 5,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final bg = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, bg);

    if (progress > 0) {
      final fg = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        fg,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MiniRingPainter old) =>
      old.progress != progress || old.color != color;
}
