class DayStatus {
  const DayStatus({required this.date, required this.practised});

  final DateTime date;
  final bool practised;
}

class StreakSummary {
  const StreakSummary({
    required this.currentStreak,
    required this.bestStreak,
    required this.practisedToday,
    required this.lastSevenDays,
  });

  final int currentStreak;
  final int bestStreak;
  final bool practisedToday;

  /// Oldest day first, today last.
  final List<DayStatus> lastSevenDays;
}