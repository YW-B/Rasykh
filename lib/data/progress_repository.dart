import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'milestones.dart';
import 'quran_repository.dart';

// ---------------------------------------------------------------------------
// Data models
// ---------------------------------------------------------------------------

/// The user's last working position in a Mutasawi session.
class LastPosition {
  final int surahNumber;
  final int chunkIndex;
  final int ayahNumber;

  const LastPosition({
    required this.surahNumber,
    required this.chunkIndex,
    required this.ayahNumber,
  });

  Map<String, dynamic> toJson() => {
    'surahNumber': surahNumber,
    'chunkIndex': chunkIndex,
    'ayahNumber': ayahNumber,
  };

  factory LastPosition.fromJson(Map<String, dynamic> j) => LastPosition(
    surahNumber: j['surahNumber'] as int,
    chunkIndex: j['chunkIndex'] as int,
    ayahNumber: j['ayahNumber'] as int,
  );

  @override
  String toString() =>
      'LastPosition(surah=$surahNumber, chunk=$chunkIndex, ayah=$ayahNumber)';
}

/// Completion state for a single chunk inside a surah, including drill state.
class ChunkProgress {
  final int surahNumber;
  final int chunkIndex;
  final int ayatCount;
  final bool completedMemorization;
  final bool completedRecall;
  final int lastAyahNumberInsideChunk; // 1-based ayah number in this surah
  final int completedSections; // 0, 1, 2, or 3
  final int ease; // 100–300, default 250 (SM-2 style)
  final int intervalDays; // current interval in days
  final DateTime? dueDate; // next scheduled recall date

  /// Reps per ayah for each of the 3 sections, so a drill interrupted
  /// mid-section resumes where it stopped.
  final List<List<int>>? sectionReps;

  const ChunkProgress({
    required this.surahNumber,
    required this.chunkIndex,
    required this.ayatCount,
    this.completedMemorization = false,
    this.completedRecall = false,
    this.lastAyahNumberInsideChunk = 0,
    this.completedSections = 0,
    this.ease = 250,
    this.intervalDays = 0,
    this.dueDate,
    this.sectionReps,
  });

  Map<String, dynamic> toJson() => {
    'surahNumber': surahNumber,
    'chunkIndex': chunkIndex,
    'ayatCount': ayatCount,
    'completedMemorization': completedMemorization,
    'completedRecall': completedRecall,
    'lastAyahNumberInsideChunk': lastAyahNumberInsideChunk,
    'completedSections': completedSections,
    'ease': ease,
    'intervalDays': intervalDays,
    'dueDate': dueDate?.toIso8601String(),
    if (sectionReps != null) 'sectionReps': sectionReps,
  };

  factory ChunkProgress.fromJson(Map<String, dynamic> j) => ChunkProgress(
    surahNumber: j['surahNumber'] as int,
    chunkIndex: j['chunkIndex'] as int,
    ayatCount: j['ayatCount'] as int,
    completedMemorization: j['completedMemorization'] as bool? ?? false,
    completedRecall: j['completedRecall'] as bool? ?? false,
    lastAyahNumberInsideChunk: j['lastAyahNumberInsideChunk'] as int? ?? 0,
    completedSections: j['completedSections'] as int? ?? 0,
    ease: j['ease'] as int? ?? 250,
    intervalDays: j['intervalDays'] as int? ?? 0,
    dueDate: j['dueDate'] != null
        ? DateTime.tryParse(j['dueDate'] as String)
        : null,
    sectionReps: (j['sectionReps'] as List?)
        ?.map((s) => (s as List).map((r) => r as int).toList())
        .toList(),
  );

  String get key => '$surahNumber:$chunkIndex';
}

/// Aggregated progress for a single surah.
class SurahProgress {
  final int surahNumber;
  final int totalAyatMemorized;
  final int chunksCompleted;

  const SurahProgress({
    required this.surahNumber,
    this.totalAyatMemorized = 0,
    this.chunksCompleted = 0,
  });
}

/// Global memorization statistics.
class ProgressStats {
  final int totalAyatMemorized;
  final int streakDays;
  final DateTime? lastActiveDate;

  const ProgressStats({
    this.totalAyatMemorized = 0,
    this.streakDays = 0,
    this.lastActiveDate,
  });
}

// ---------------------------------------------------------------------------
// SharedPreferences keys
// ---------------------------------------------------------------------------
class _K {
  static const lastPosition = 'last_position_json';
  static const chunkMap = 'chunk_progress_map_json';
  static const totalAyat = 'total_ayat_memorized';
  static const streakDays = 'streak_days';
  static const lastActiveDate = 'last_active_date';
  static const requireRecallForStats = 'require_recall_for_stats';
  static const dailyTargetAyat = 'daily_target_ayat';
  static const celebratedMilestones = 'celebrated_milestones';
  static const weakJoins = 'weak_joins';
  static const todayDate = 'today_ayat_date';
  static const todayAyat = 'today_ayat_count';
}

// ---------------------------------------------------------------------------
// ProgressController
// ---------------------------------------------------------------------------

class ProgressController extends ChangeNotifier {
  static final ProgressController _instance = ProgressController._();
  factory ProgressController() => _instance;
  ProgressController._();

  late SharedPreferences _prefs;
  bool _loaded = false;

  // Cached state
  LastPosition? lastPosition;
  final Map<String, ChunkProgress> _chunks = {};
  int totalAyatMemorized = 0;
  int streakDays = 0;
  DateTime? lastActiveDate;

  // Settings
  bool requireRecallForStats = false;
  int dailyTargetAyat = 10;

  // Joins ("surah:ayah", the ayah BEFORE the join) missed in recall.
  final Set<String> _weakJoins = {};

  // Ayat newly memorized today (resets each day).
  String? _ayatDay;
  int _todayAyat = 0;

  // Milestones
  final Set<String> _celebrated = {};
  final List<Milestone> _milestoneQueue = [];

  /// The next milestone waiting to be celebrated, or null.
  final ValueNotifier<Milestone?> pendingMilestone = ValueNotifier(null);

  bool get hasLastPosition => lastPosition != null;

  /// Call once at app startup.
  Future<void> init() async {
    if (_loaded) return;
    _prefs = await SharedPreferences.getInstance();
    _readAll();
    _loaded = true;
    debugPrint('[Progress] init complete:');
    debugPrint('[Progress]   lastPosition = $lastPosition');
    debugPrint('[Progress]   totalAyatMemorized = $totalAyatMemorized');
    debugPrint('[Progress]   streakDays = $streakDays');
    debugPrint('[Progress]   chunks loaded = ${_chunks.length}');
    for (final c in _chunks.values) {
      debugPrint(
        '[Progress]     ${c.key} → ayat=${c.ayatCount} '
        'sections=${c.completedSections} '
        'lastAyah=${c.lastAyahNumberInsideChunk} '
        'done=${c.completedMemorization}',
      );
    }
  }

  /// Reads a stored value, or null when it is missing or of another type, so
  /// damaged storage can never stop the app from opening.
  T? _read<T>(String key) {
    final v = _prefs.get(key);
    return v is T ? v : null;
  }

  Iterable<String> _readStrings(String key) =>
      (_read<List<dynamic>>(key) ?? const []).whereType<String>();

  void _readAll() {
    final posJson = _read<String>(_K.lastPosition);
    if (posJson != null) {
      try {
        lastPosition = LastPosition.fromJson(
          json.decode(posJson) as Map<String, dynamic>,
        );
      } catch (e) {
        debugPrint('[Progress] Failed to parse lastPosition, skipping: $e');
        lastPosition = null;
      }
    }

    final mapJson = _read<String>(_K.chunkMap);
    if (mapJson != null) {
      try {
        final decoded = json.decode(mapJson) as Map<String, dynamic>;
        for (final entry in decoded.entries) {
          _chunks[entry.key] = ChunkProgress.fromJson(
            entry.value as Map<String, dynamic>,
          );
        }
      } catch (e) {
        debugPrint('[Progress] Failed to parse chunkMap, skipping: $e');
        _chunks.clear();
      }
    }

    totalAyatMemorized = _read<int>(_K.totalAyat) ?? 0;
    streakDays = _read<int>(_K.streakDays) ?? 0;
    final dateStr = _read<String>(_K.lastActiveDate);
    if (dateStr != null) {
      lastActiveDate = DateTime.tryParse(dateStr);
    }
    requireRecallForStats = _read<bool>(_K.requireRecallForStats) ?? false;
    dailyTargetAyat = _read<int>(_K.dailyTargetAyat) ?? 10;
    _celebrated.addAll(_readStrings(_K.celebratedMilestones));
    _weakJoins.addAll(_readStrings(_K.weakJoins));
    _ayatDay = _read<String>(_K.todayDate);
    _todayAyat = _read<int>(_K.todayAyat) ?? 0;
  }

  /// Re-reads everything from storage (used after restoring a backup).
  void reloadFromPrefs() {
    lastPosition = null;
    lastActiveDate = null;
    _chunks.clear();
    _celebrated.clear();
    _weakJoins.clear();
    _milestoneQueue.clear();
    pendingMilestone.value = null;
    _readAll();
    notifyListeners();
  }

  // ---------- Public API ----------

  /// Save the user's current working position.
  Future<void> saveLastPosition(LastPosition pos) async {
    lastPosition = pos;
    await _prefs.setString(_K.lastPosition, json.encode(pos.toJson()));
    debugPrint('[Progress] saveLastPosition → $pos');
    notifyListeners();
  }

  /// Load last position (also available via the cached [lastPosition] field).
  LastPosition? loadLastPosition() => lastPosition;

  /// Load saved drill state for a specific chunk.
  ChunkProgress? loadChunkProgress(int surahNumber, int chunkIndex) {
    final key = '$surahNumber:$chunkIndex';
    return _chunks[key];
  }

  /// Persist the current drill state for a chunk (called on every rep).
  Future<void> saveChunkProgress(ChunkProgress progress) async {
    _chunks[progress.key] = progress;
    await _saveChunkMap();
    debugPrint(
      '[Progress] saveChunkProgress → ${progress.key} '
      'lastAyah=${progress.lastAyahNumberInsideChunk} '
      'sections=${progress.completedSections} '
      'done=${progress.completedMemorization}',
    );
    notifyListeners();
  }

  /// Saves an in-progress drill (called on every rep). Keeps what earlier
  /// sessions recorded — completion, recall and the review schedule — so
  /// repeating a finished part never un-finishes it.
  Future<void> saveDrillState({
    required int surahNumber,
    required int chunkIndex,
    required int ayatCount,
    required int lastAyahNumber,
    required int completedSections,
    required List<List<int>> sectionReps,
  }) async {
    final existing = _chunks['$surahNumber:$chunkIndex'];
    final done = existing?.completedMemorization ?? false;
    await saveChunkProgress(
      ChunkProgress(
        surahNumber: surahNumber,
        chunkIndex: chunkIndex,
        ayatCount: ayatCount,
        completedMemorization: done,
        completedRecall: existing?.completedRecall ?? false,
        lastAyahNumberInsideChunk: lastAyahNumber,
        completedSections: done ? 3 : completedSections,
        ease: existing?.ease ?? 250,
        intervalDays: existing?.intervalDays ?? 0,
        dueDate: existing?.dueDate,
        sectionReps: [for (final s in sectionReps) List<int>.of(s)],
      ),
    );
  }

  /// Called when the user completes "Link All 3 Sections" for a chunk.
  ///
  /// Guards against double-counting: if the chunk is already marked complete,
  /// the global total is NOT incremented again.
  Future<void> markChunkCompleted({
    required int surahNumber,
    required int chunkIndex,
    required int ayatCount,
    required int lastAyahNumber,
    int? nextChunkFirstAyah,
    int? nextChunkIndex,
  }) async {
    debugPrint(
      '[Progress] markChunkCompleted → surah=$surahNumber '
      'chunk=$chunkIndex ayat=$ayatCount lastAyah=$lastAyahNumber',
    );

    final key = '$surahNumber:$chunkIndex';
    final alreadyDone = _chunks[key]?.completedMemorization ?? false;

    final prevEase = _chunks[key]?.ease ?? 250;
    final prevInterval = _chunks[key]?.intervalDays ?? 0;
    final prevDue = _chunks[key]?.dueDate;
    final prevRecall = _chunks[key]?.completedRecall ?? false;

    _chunks[key] = ChunkProgress(
      surahNumber: surahNumber,
      chunkIndex: chunkIndex,
      ayatCount: ayatCount,
      completedMemorization: true,
      completedRecall: prevRecall,
      lastAyahNumberInsideChunk: lastAyahNumber,
      completedSections: 3,
      ease: prevEase,
      intervalDays: prevInterval,
      dueDate: prevDue,
    );
    await _saveChunkMap();

    if (!alreadyDone) {
      totalAyatMemorized += ayatCount;
      await _prefs.setInt(_K.totalAyat, totalAyatMemorized);
      await _addTodayAyat(ayatCount);
      debugPrint('[Progress]   new totalAyatMemorized = $totalAyatMemorized');

      // Initialize recall: first review tomorrow.
      final today = _todayDate();
      final existing = _chunks[key]!;
      _chunks[key] = ChunkProgress(
        surahNumber: existing.surahNumber,
        chunkIndex: existing.chunkIndex,
        ayatCount: existing.ayatCount,
        completedMemorization: existing.completedMemorization,
        completedRecall: existing.completedRecall,
        lastAyahNumberInsideChunk: existing.lastAyahNumberInsideChunk,
        completedSections: existing.completedSections,
        ease: existing.ease,
        intervalDays: 1,
        dueDate: _addDays(today, 1),
      );
      await _saveChunkMap();
    } else {
      debugPrint(
        '[Progress]   chunk already completed, skipping total increment',
      );
    }

    await _updateStreak();
    await _checkMilestones(surahNumber: surahNumber);

    // Advance last position to next chunk or keep as-is.
    if (nextChunkIndex != null && nextChunkFirstAyah != null) {
      final nextPos = LastPosition(
        surahNumber: surahNumber,
        chunkIndex: nextChunkIndex,
        ayahNumber: nextChunkFirstAyah,
      );
      await saveLastPosition(nextPos);
      debugPrint('[Progress]   advanced lastPosition → $nextPos');
    } else {
      debugPrint('[Progress]   no next chunk, keeping lastPosition as-is');
    }

    notifyListeners();
  }

  /// New reviews scheduled per day when many parts are added at once.
  static const _knownPartsPerDay = 5;

  /// Adds parts the user memorized before using the app. They skip the drill
  /// and go straight into review, spread over the coming days. Returns what
  /// was stored before for each part added, for [undoKnown].
  ///
  /// They are not today's work, so neither the daily count nor the streak
  /// changes, and milestones they pass are recorded without a celebration.
  Future<Map<String, ChunkProgress?>> markKnown(
    Iterable<ChunkProgress> parts,
  ) async {
    final today = _todayDate();
    final perDay = <int, int>{};
    for (final c in _chunks.values) {
      if (c.dueDate == null) continue;
      final day = epochDay(c.dueDate!);
      perDay[day] = (perDay[day] ?? 0) + 1;
    }

    final previous = <String, ChunkProgress?>{};
    var offset = 1;
    for (final p in parts) {
      final existing = _chunks[p.key];
      if (existing?.completedMemorization ?? false) continue;
      while ((perDay[epochDay(_addDays(today, offset))] ?? 0) >=
          _knownPartsPerDay) {
        offset++;
      }
      final due = _addDays(today, offset);
      perDay[epochDay(due)] = (perDay[epochDay(due)] ?? 0) + 1;
      _chunks[p.key] = ChunkProgress(
        surahNumber: p.surahNumber,
        chunkIndex: p.chunkIndex,
        ayatCount: p.ayatCount,
        completedMemorization: true,
        completedRecall: existing?.completedRecall ?? false,
        lastAyahNumberInsideChunk: p.lastAyahNumberInsideChunk,
        completedSections: 3,
        intervalDays: 7,
        dueDate: due,
      );
      totalAyatMemorized += p.ayatCount;
      previous[p.key] = existing;
    }
    if (previous.isEmpty) return previous;

    await _saveChunkMap();
    await _prefs.setInt(_K.totalAyat, totalAyatMemorized);
    for (final t in kAyatMilestones) {
      if (totalAyatMemorized >= t) {
        _celebrated.add(Milestone(MilestoneKind.ayat, t).id);
      }
    }
    await _prefs.setStringList(_K.celebratedMilestones, _celebrated.toList());
    notifyListeners();
    return previous;
  }

  /// Reverts [markKnown], given what it returned.
  Future<void> undoKnown(Map<String, ChunkProgress?> previous) async {
    for (final MapEntry(:key, value: before) in previous.entries) {
      final removed = _chunks.remove(key);
      if (removed != null) totalAyatMemorized -= removed.ayatCount;
      if (before != null) _chunks[key] = before;
    }
    _celebrated.removeWhere(
      (id) => kAyatMilestones.any(
        (t) =>
            t > totalAyatMemorized && id == Milestone(MilestoneKind.ayat, t).id,
      ),
    );
    await _saveChunkMap();
    await _prefs.setInt(_K.totalAyat, totalAyatMemorized);
    await _prefs.setStringList(_K.celebratedMilestones, _celebrated.toList());
    notifyListeners();
  }

  /// A finished random test counts as revision for the daily streak.
  Future<void> recordRevision() async {
    await _updateStreak();
    await _checkMilestones();
    notifyListeners();
  }

  /// Whether there is anything to ask in a random test.
  bool get canTest =>
      _chunks.values.any((c) => c.completedMemorization && c.ayatCount > 1);

  /// Due day (see [epochDay]) of every memorized part, for the reminder.
  List<int> get dueDays => [
    for (final c in _chunks.values)
      if (c.completedMemorization) c.dueDate == null ? 0 : epochDay(c.dueDate!),
  ];

  /// Returns per-surah progress for every surah that has at least one
  /// completed chunk.
  ///
  /// If [requireRecallForStats] is true, only chunks with both
  /// memorization AND recall completed are counted.
  Map<int, SurahProgress> loadAllSurahProgress() {
    final map = <int, SurahProgress>{};
    for (final cp in _chunks.values) {
      if (!cp.completedMemorization) continue;
      if (requireRecallForStats && !cp.completedRecall) continue;
      final existing = map[cp.surahNumber];
      map[cp.surahNumber] = SurahProgress(
        surahNumber: cp.surahNumber,
        totalAyatMemorized: (existing?.totalAyatMemorized ?? 0) + cp.ayatCount,
        chunksCompleted: (existing?.chunksCompleted ?? 0) + 1,
      );
    }
    return map;
  }

  /// Returns chunks where memorization is done and recall is DUE today
  /// (or overdue). Sorted by oldest due first, limited to [limit].
  /// Falls back to chunks with no dueDate (never scheduled) for backwards
  /// compatibility.
  List<ChunkProgress> chunksNeedingRecall({int limit = 3}) {
    final today = _todayDate();
    final due = <ChunkProgress>[];

    for (final cp in _chunks.values) {
      if (!cp.completedMemorization) continue;
      // Include if due today/overdue, OR if never scheduled (legacy data).
      if (cp.dueDate == null) {
        due.add(cp);
      } else if (!cp.dueDate!.isAfter(today)) {
        due.add(cp);
      }
    }

    due.sort(
      (a, b) =>
          (a.dueDate ?? DateTime(2000)).compareTo(b.dueDate ?? DateTime(2000)),
    );

    return due.length > limit ? due.sublist(0, limit) : due;
  }

  /// Number of parts whose review is due today or overdue.
  int get dueReviewCount => chunksNeedingRecall(limit: 1 << 30).length;

  /// Ayat newly memorized today.
  int get ayatMemorizedToday =>
      _ayatDay == _dayKey(_todayDate()) ? _todayAyat : 0;

  Future<void> _addTodayAyat(int n) async {
    final today = _dayKey(_todayDate());
    if (_ayatDay != today) {
      _ayatDay = today;
      _todayAyat = 0;
    }
    _todayAyat += n;
    await _prefs.setString(_K.todayDate, today);
    await _prefs.setInt(_K.todayAyat, _todayAyat);
  }

  String _dayKey(DateTime d) => '${d.year}-${d.month}-${d.day}';

  // ---------- Weak joins ----------

  /// Records that the user didn't know which ayah follows [ayahNumber].
  Future<void> markWeakJoin(int surahNumber, int ayahNumber) async {
    if (_weakJoins.add('$surahNumber:$ayahNumber')) {
      await _prefs.setStringList(_K.weakJoins, _weakJoins.toList());
      notifyListeners();
    }
  }

  /// The join was answered correctly first time; it is no longer weak.
  Future<void> clearWeakJoin(int surahNumber, int ayahNumber) async {
    if (_weakJoins.remove('$surahNumber:$ayahNumber')) {
      await _prefs.setStringList(_K.weakJoins, _weakJoins.toList());
      notifyListeners();
    }
  }

  bool isWeakJoin(int surahNumber, int ayahNumber) =>
      _weakJoins.contains('$surahNumber:$ayahNumber');

  /// Update the requireRecallForStats setting.
  Future<void> setRequireRecallForStats(bool value) async {
    requireRecallForStats = value;
    await _prefs.setBool(_K.requireRecallForStats, value);
    notifyListeners();
  }

  /// Update the daily target ayat setting.
  Future<void> setDailyTargetAyat(int value) async {
    dailyTargetAyat = value;
    await _prefs.setInt(_K.dailyTargetAyat, value);
    notifyListeners();
  }

  /// Returns global stats.
  ProgressStats loadStats() => ProgressStats(
    totalAyatMemorized: totalAyatMemorized,
    streakDays: streakDays,
    lastActiveDate: lastActiveDate,
  );

  /// Check if a specific chunk has been completed.
  bool isChunkCompleted(int surahNumber, int chunkIndex) {
    final key = '$surahNumber:$chunkIndex';
    return _chunks[key]?.completedMemorization ?? false;
  }

  /// Check if recall has been completed for a specific chunk.
  bool isRecallCompleted(int surahNumber, int chunkIndex) {
    final key = '$surahNumber:$chunkIndex';
    return _chunks[key]?.completedRecall ?? false;
  }

  /// Mark the recall challenge as completed for a chunk.
  Future<void> markRecallCompleted(int surahNumber, int chunkIndex) async {
    final key = '$surahNumber:$chunkIndex';
    final existing = _chunks[key];
    _chunks[key] = ChunkProgress(
      surahNumber: surahNumber,
      chunkIndex: chunkIndex,
      ayatCount: existing?.ayatCount ?? 0,
      completedMemorization: existing?.completedMemorization ?? false,
      completedRecall: true,
      lastAyahNumberInsideChunk: existing?.lastAyahNumberInsideChunk ?? 0,
      completedSections: existing?.completedSections ?? 0,
      ease: existing?.ease ?? 250,
      intervalDays: existing?.intervalDays ?? 0,
      dueDate: existing?.dueDate,
    );
    await _saveChunkMap();
    debugPrint(
      '[Progress] markRecallCompleted → surah=$surahNumber chunk=$chunkIndex',
    );
    // Revision counts toward the daily streak too.
    await _updateStreak();
    await _checkMilestones();
    notifyListeners();
  }

  /// Advance the spaced-repetition schedule for a chunk after recall.
  Future<void> scheduleRecall({
    required int surahNumber,
    required int chunkIndex,
    required bool wasEasy,
  }) async {
    final key = '$surahNumber:$chunkIndex';
    final existing = _chunks[key];
    if (existing == null) return;

    final today = _todayDate();
    var ease = existing.ease;
    var interval = existing.intervalDays;

    if (wasEasy) {
      ease = (ease + 20).clamp(130, 300);
      interval = interval == 0 ? 1 : (interval * 1.8).round().clamp(1, 60);
    } else {
      ease = (ease - 30).clamp(130, 300);
      interval = 1;
    }

    _chunks[key] = ChunkProgress(
      surahNumber: existing.surahNumber,
      chunkIndex: existing.chunkIndex,
      ayatCount: existing.ayatCount,
      completedMemorization: existing.completedMemorization,
      completedRecall: existing.completedRecall,
      lastAyahNumberInsideChunk: existing.lastAyahNumberInsideChunk,
      completedSections: existing.completedSections,
      ease: ease,
      intervalDays: interval,
      dueDate: _addDays(today, interval),
    );
    await _saveChunkMap();
    debugPrint(
      '[Progress] scheduleRecall → $key ease=$ease interval=$interval '
      'nextDue=${_addDays(today, interval)}',
    );
    notifyListeners();
  }

  /// Call once the pending milestone has been shown; queues up the next one.
  void dismissMilestone() {
    if (_milestoneQueue.isNotEmpty) _milestoneQueue.removeAt(0);
    pendingMilestone.value = _milestoneQueue.isEmpty
        ? null
        : _milestoneQueue.first;
  }

  /// Queues any newly reached milestones. When several thresholds of the
  /// same kind are crossed at once (e.g. after an app update), only the
  /// highest is celebrated; the rest are recorded silently.
  Future<void> _checkMilestones({int? surahNumber}) async {
    final fresh = <Milestone>[];

    void consider(MilestoneKind kind, List<int> thresholds, int current) {
      Milestone? best;
      for (final t in thresholds) {
        if (current < t) break;
        final m = Milestone(kind, t);
        if (_celebrated.add(m.id)) best = m;
      }
      if (best != null) fresh.add(best);
    }

    consider(MilestoneKind.streak, kStreakMilestones, streakDays);
    consider(MilestoneKind.ayat, kAyatMilestones, totalAyatMemorized);

    if (surahNumber != null) {
      final total = QuranRepository().getSurah(surahNumber)?.verses ?? 0;
      final done = _chunks.values
          .where((c) => c.surahNumber == surahNumber && c.completedMemorization)
          .fold<int>(0, (sum, c) => sum + c.ayatCount);
      final m = Milestone(MilestoneKind.surah, surahNumber);
      if (total > 0 && done >= total && _celebrated.add(m.id)) {
        // A finished surah is the biggest moment; show it first.
        fresh.insert(0, m);
      }
    }

    if (fresh.isEmpty) return;
    await _prefs.setStringList(_K.celebratedMilestones, _celebrated.toList());
    _milestoneQueue.addAll(fresh);
    pendingMilestone.value ??= _milestoneQueue.first;
    debugPrint('[Progress] milestones reached → ${fresh.map((m) => m.id)}');
  }

  // ---------- Internal helpers ----------

  Future<void> _saveChunkMap() async {
    final encoded = <String, dynamic>{};
    for (final entry in _chunks.entries) {
      encoded[entry.key] = entry.value.toJson();
    }
    await _prefs.setString(_K.chunkMap, json.encode(encoded));
  }

  Future<void> _updateStreak() async {
    final today = _todayDate();
    if (lastActiveDate != null) {
      final diff = epochDay(today) - epochDay(lastActiveDate!);
      if (diff == 0) return;
      if (diff == 1) {
        streakDays += 1;
      } else {
        streakDays = 1;
      }
    } else {
      streakDays = 1;
    }
    lastActiveDate = today;
    await _prefs.setInt(_K.streakDays, streakDays);
    await _prefs.setString(_K.lastActiveDate, today.toIso8601String());
  }

  DateTime _todayDate() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  /// Calendar days, not 24-hour blocks: days are 23 or 25 hours long when
  /// the clocks change.
  static DateTime _addDays(DateTime d, int days) =>
      DateTime(d.year, d.month, d.day + days);

  /// Days since 1970 for the calendar date of [d].
  static int epochDay(DateTime d) =>
      DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;
}
