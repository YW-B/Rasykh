import 'package:flutter_test/flutter_test.dart';
import 'package:rasykh/data/milestones.dart';
import 'package:rasykh/data/progress_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('milestones fire once, highest threshold only', () async {
    // An existing user who already memorized 120 ayat before this feature.
    SharedPreferences.setMockInitialValues({'total_ayat_memorized': 120});
    final pc = ProgressController();
    await pc.init();
    expect(pc.pendingMilestone.value, isNull);

    // Any activity triggers the check: 10, 50 and 100 are all crossed,
    // but only 100 is celebrated.
    await pc.markRecallCompleted(1, 0);
    expect(pc.pendingMilestone.value, const Milestone(MilestoneKind.ayat, 100));

    pc.dismissMilestone();
    expect(pc.pendingMilestone.value, isNull);

    // Crossing 250 later celebrates exactly that one.
    await pc.markChunkCompleted(
      surahNumber: 2,
      chunkIndex: 0,
      ayatCount: 140,
      lastAyahNumber: 140,
    );
    expect(pc.pendingMilestone.value, const Milestone(MilestoneKind.ayat, 250));
    pc.dismissMilestone();

    // Repeating the same chunk adds nothing new.
    await pc.markChunkCompleted(
      surahNumber: 2,
      chunkIndex: 0,
      ayatCount: 140,
      lastAyahNumber: 140,
    );
    expect(pc.pendingMilestone.value, isNull);

    final saved = (await SharedPreferences.getInstance()).getStringList(
      'celebrated_milestones',
    );
    expect(saved, containsAll(['ayat:10', 'ayat:50', 'ayat:100', 'ayat:250']));
  });
}
