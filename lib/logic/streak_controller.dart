import 'package:flutter/foundation.dart';

import '../data/streak_repository.dart';
import '../models/streak_summary.dart';
import 'streak_calculator.dart';

/// Holds the streak state. The screen listens to it and redraws on changes.
class StreakController extends ChangeNotifier {
  StreakController({
    required this.repository,
    this.calculator = const StreakCalculator(),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final StreakRepository repository;
  final StreakCalculator calculator;
  final DateTime Function() _clock;

  Set<DateTime> _days = {};
  StreakSummary? _summary;
  bool _isLoading = true;
  bool _isSaving = false;
  String? _error;

  StreakSummary? get summary => _summary;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  String? get error => _error;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _days = await repository.loadPractisedDays();
      _summary = calculator.summarise(_days, _clock());
    } catch (_) {
      _error = 'Could not load your streak. Please try again.';
    }
    _isLoading = false;
    notifyListeners();
  }

  /// The streak can go up only once per day.
  Future<void> markPractisedToday() async {
    final today = dateOnly(_clock());
    if (_summary == null || _isSaving || _days.contains(today)) return;

    _isSaving = true;
    _error = null;
    notifyListeners();
    try {
      await repository.savePractisedDay(today);
      _days = {..._days, today};
      _summary = calculator.summarise(_days, _clock());
    } catch (_) {
      _error = 'Could not save. Please try again.';
    }
    _isSaving = false;
    notifyListeners();
  }
}