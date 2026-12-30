import 'package:flutter/material.dart';

import '../data/mutasawi_logic.dart';
import '../data/progress_repository.dart';
import '../data/quran_repository.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/glass_widgets.dart';
import '../widgets/ambient_background.dart';

/// A finished part, for [ProgressController.markKnown].
ChunkProgress knownPart(Surah surah, MemorizationChunk chunk) => ChunkProgress(
  surahNumber: surah.number,
  chunkIndex: chunk.index,
  ayatCount: chunk.ayat.length,
  lastAyahNumberInsideChunk: chunk.ayat.last.number,
);

/// Lets people who already memorized surahs add them straight to review
/// instead of drilling every ayah again.
class KnownSurahsScreen extends StatefulWidget {
  const KnownSurahsScreen({super.key});

  @override
  State<KnownSurahsScreen> createState() => _KnownSurahsScreenState();
}

class _KnownSurahsScreenState extends State<KnownSurahsScreen> {
  static const _juzAmmaStart = 78;

  final Set<int> _selected = {};

  // Shortest surahs first: that is where most people's hifz starts.
  final List<Surah> _surahs = QuranRepository()
      .getAllSurahs()
      .reversed
      .toList();

  late final Set<int> _alreadyDone = {
    for (final s in _surahs)
      if (buildChunks(
        s.ayat,
      ).every((c) => ProgressController().isChunkCompleted(s.number, c.index)))
        s.number,
  };

  Iterable<int> get _juzAmma => _surahs
      .map((s) => s.number)
      .where((n) => n >= _juzAmmaStart && !_alreadyDone.contains(n));

  void _toggleJuzAmma() => setState(() {
    if (_selected.containsAll(_juzAmma)) {
      _selected.removeAll(_juzAmma);
    } else {
      _selected.addAll(_juzAmma);
    }
  });

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final l = context.l10n;
    final pc = ProgressController();
    final previous = await pc.markKnown([
      for (final s in _surahs)
        if (_selected.contains(s.number))
          for (final c in buildChunks(s.ayat)) knownPart(s, c),
    ]);
    navigator.pop();
    messenger.showSnackBar(
      SnackBar(
        content: Text(l.knownAdded),
        action: SnackBarAction(
          label: l.undo,
          onPressed: () => pc.undoKnown(previous),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final juzAmmaSelected =
        _juzAmma.isNotEmpty && _selected.containsAll(_juzAmma);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const AmbientBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                            l.knownOpen,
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
                  Text(
                    l.knownDesc,
                    style: uiText(
                      context,
                      color: AppColors.emerald100.withValues(alpha: 0.60),
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilterChip(
                    label: Text(
                      l.juzAmma,
                      style: uiText(
                        context,
                        fontSize: 13,
                        color: juzAmmaSelected
                            ? AppColors.darkerEmerald
                            : AppColors.emerald100,
                      ),
                    ),
                    selected: juzAmmaSelected,
                    checkmarkColor: AppColors.darkerEmerald,
                    selectedColor: AppColors.emerald400,
                    backgroundColor: Colors.white.withValues(alpha: 0.05),
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.10),
                    ),
                    onSelected: _juzAmma.isEmpty
                        ? null
                        : (_) => _toggleJuzAmma(),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Material(
                      type: MaterialType.transparency,
                      child: ListView.builder(
                        itemCount: _surahs.length,
                        itemBuilder: (context, i) => _buildTile(_surahs[i]),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _selected.isEmpty ? null : _save,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.emerald500,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.white.withValues(
                            alpha: 0.06,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          _selected.isEmpty
                              ? l.knownAdd
                              : '${l.knownAdd} (${_selected.length})',
                          style: uiText(
                            context,
                            color: Colors.white.withValues(
                              alpha: _selected.isEmpty ? 0.40 : 1,
                            ),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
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

  Widget _buildTile(Surah surah) {
    final done = _alreadyDone.contains(surah.number);
    return CheckboxListTile(
      contentPadding: EdgeInsets.zero,
      activeColor: AppColors.emerald500,
      checkColor: Colors.white,
      value: done || _selected.contains(surah.number),
      onChanged: done
          ? null
          : (v) => setState(() {
              if (v ?? false) {
                _selected.add(surah.number);
              } else {
                _selected.remove(surah.number);
              }
            }),
      title: Text(
        '${surah.number}. ${surahTitle(context, surah)}',
        style: uiText(
          context,
          color: Colors.white.withValues(alpha: done ? 0.45 : 1),
          fontSize: 15,
        ),
      ),
      subtitle: Text(
        context.l10n.ayatCount(surah.ayat.length),
        style: uiText(
          context,
          color: AppColors.emerald100.withValues(alpha: 0.45),
          fontSize: 12,
        ),
      ),
    );
  }
}
