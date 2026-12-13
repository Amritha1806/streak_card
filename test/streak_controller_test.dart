import 'package:flutter_test/flutter_test.dart';
import 'package:streak_card/data/streak_repository.dart';
import 'package:streak_card/logic/streak_controller.dart';

void main() {
  final now = DateTime(2026, 12, 13, 9);

  StreakController buildController() => StreakController(
        repository: FakeStreakRepository(now: now),
        clock: () => now,
      );

  test('loads the sample data', () async {
    final controller = buildController();
    await controller.load();
    expect(controller.summary!.currentStreak, 4);
    expect(controller.summary!.bestStreak, 6);
    expect(controller.summary!.practisedToday, false);
  });

  test('I practised today raises the streak only once per day', () async {
    final controller = buildController();
    await controller.load();

    await controller.markPractisedToday();
    expect(controller.summary!.currentStreak, 5);
    expect(controller.summary!.practisedToday, true);

    await controller.markPractisedToday();
    expect(controller.summary!.currentStreak, 5);
  });
}