/// Achievements worth celebrating with a shareable card.
enum MilestoneKind { streak, ayat, surah }

class Milestone {
  final MilestoneKind kind;

  /// Streak days, total ayat memorized, or the surah number.
  final int value;

  const Milestone(this.kind, this.value);

  String get id => '${kind.name}:$value';

  @override
  bool operator ==(Object other) =>
      other is Milestone && other.kind == kind && other.value == value;

  @override
  int get hashCode => Object.hash(kind, value);
}

const List<int> kStreakMilestones = [3, 7, 14, 30, 50, 100, 200, 365];

const List<int> kAyatMilestones = [
  10, 50, 100, 250, 500, 1000, 2000, 3000, 4000, 5000, 6236, //
];
