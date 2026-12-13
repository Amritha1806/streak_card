import '../logic/streak_calculator.dart';

/// Where practice days are loaded from and saved to.
/// Later this can be replaced by a Firestore version without touching the UI.
abstract class StreakRepository {
  Future<Set<DateTime>> loadPractisedDays();
  Future<void> savePractisedDay(DateTime day);
}

/// Fake data source with sample data, kept only in memory.
class FakeStreakRepository implements StreakRepository {
  FakeStreakRepository({DateTime? now}) : _days = _sampleDays(now ?? DateTime.now());

  final Set<DateTime> _days;

  // A 4-day run ending yesterday, a missed day, then an older 6-day run.
  static Set<DateTime> _sampleDays(DateTime now) {
    final today = dateOnly(now);
    const offsets = [1, 2, 3, 4, 6, 7, 8, 9, 10, 11];
    return {for (final offset in offsets) addDays(today, -offset)};
  }

  @override
  Future<Set<DateTime>> loadPractisedDays() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return Set<DateTime>.of(_days);
  }

  @override
  Future<void> savePractisedDay(DateTime day) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    _days.add(dateOnly(day));
  }
}