import '../models/streak_summary.dart';

DateTime dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

DateTime addDays(DateTime value, int days) =>
    DateTime(value.year, value.month, value.day + days);

int _dayNumber(DateTime value) =>
    DateTime.utc(value.year, value.month, value.day).millisecondsSinceEpoch ~/
    Duration.millisecondsPerDay;

/// Pure streak rules. It has no UI and no storage, so it is easy to test.
class StreakCalculator {
  const StreakCalculator();

  StreakSummary summarise(Set<DateTime> practisedDays, DateTime now) {
    final today = dateOnly(now);
    final todayNumber = _dayNumber(today);
    final numbers = practisedDays.map(_dayNumber).toSet();
    final practisedToday = numbers.contains(todayNumber);

    // The streak stays alive until the end of today if yesterday was practised.
    var cursor = practisedToday ? todayNumber : todayNumber - 1;
    var current = 0;
    while (numbers.contains(cursor)) {
      current++;
      cursor--;
    }

    final sorted = numbers.toList()..sort();
    var best = 0;
    var run = 0;
    int? previous;
    for (final number in sorted) {
      run = (previous != null && number == previous + 1) ? run + 1 : 1;
      if (run > best) best = run;
      previous = number;
    }

    final lastSeven = <DayStatus>[
      for (var offset = 6; offset >= 0; offset--)
        DayStatus(
          date: addDays(today, -offset),
          practised: numbers.contains(todayNumber - offset),
        ),
    ];

    return StreakSummary(
      currentStreak: current,
      bestStreak: best,
      practisedToday: practisedToday,
      lastSevenDays: lastSeven,
    );
  }
}