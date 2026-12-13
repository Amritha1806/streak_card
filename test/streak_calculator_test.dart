import 'package:flutter_test/flutter_test.dart';
import 'package:streak_card/logic/streak_calculator.dart';

void main() {
  const calculator = StreakCalculator();
  final now = DateTime(2026, 12, 13, 10, 30);
  final today = DateTime(2026, 12, 13);

  Set<DateTime> daysAgo(List<int> offsets) =>
      {for (final offset in offsets) addDays(today, -offset)};

  test('no practice gives a streak of 0', () {
    final summary = calculator.summarise({}, now);
    expect(summary.currentStreak, 0);
    expect(summary.bestStreak, 0);
    expect(summary.practisedToday, false);
  });

  test('practising only today gives a streak of 1', () {
    final summary = calculator.summarise(daysAgo([0]), now);
    expect(summary.currentStreak, 1);
    expect(summary.practisedToday, true);
  });

  test('a streak ending yesterday is still alive today', () {
    final summary = calculator.summarise(daysAgo([1, 2, 3]), now);
    expect(summary.currentStreak, 3);
    expect(summary.practisedToday, false);
  });

  test('a missed day resets the current streak but keeps the best', () {
    final summary = calculator.summarise(daysAgo([2, 3, 4]), now);
    expect(summary.currentStreak, 0);
    expect(summary.bestStreak, 3);
  });

  test('practising today extends a streak ending yesterday', () {
    final summary = calculator.summarise(daysAgo([0, 1, 2]), now);
    expect(summary.currentStreak, 3);
  });

  test('best streak finds the longest earlier run', () {
    final summary = calculator.summarise(daysAgo([0, 1, 4, 5, 6, 7]), now);
    expect(summary.currentStreak, 2);
    expect(summary.bestStreak, 4);
  });

  test('last seven days are oldest first and today is last', () {
    final summary = calculator.summarise(daysAgo([0, 2]), now);
    expect(summary.lastSevenDays.length, 7);
    expect(summary.lastSevenDays[6].practised, true);
    expect(summary.lastSevenDays[4].practised, true);
    expect(summary.lastSevenDays[5].practised, false);
    expect(summary.lastSevenDays[0].practised, false);
  });

  test('the time of day is ignored', () {
    final summary =
        calculator.summarise({DateTime(2026, 12, 13, 23, 59)}, now);
    expect(summary.practisedToday, true);
  });
}