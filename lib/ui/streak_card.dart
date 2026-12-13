import 'package:material_ui/material_ui.dart';

import '../models/streak_summary.dart';

class StreakCard extends StatelessWidget {
  const StreakCard({
    super.key,
    required this.summary,
    required this.isSaving,
    required this.onPractised,
  });

  final StreakSummary summary;
  final bool isSaving;
  final VoidCallback onPractised;

  static const _weekdayLetters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  static String _dayWord(int count) => count == 1 ? 'day' : 'days';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final days = summary.lastSevenDays;
    final current = summary.currentStreak;
    final best = summary.bestStreak;

    final String buttonText;
    if (summary.practisedToday) {
      buttonText = 'Practised today';
    } else if (isSaving) {
      buttonText = 'Saving...';
    } else {
      buttonText = 'I practised today';
    }

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.local_fire_department,
                  size: 52,
                  color: current > 0 ? Colors.deepOrange : Colors.grey,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$current ${_dayWord(current)} streak',
                        style: theme.textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Best streak: $best ${_dayWord(best)}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Last 7 days', style: theme.textTheme.titleSmall),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < days.length; i++)
                  _DayDot(
                    letter: _weekdayLetters[days[i].date.weekday - 1],
                    practised: days[i].practised,
                    isToday: i == days.length - 1,
                  ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed:
                    (summary.practisedToday || isSaving) ? null : onPractised,
                icon: Icon(summary.practisedToday ? Icons.check : Icons.edit),
                label: Text(buttonText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({
    required this.letter,
    required this.practised,
    required this.isToday,
  });

  final String letter;
  final bool practised;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(letter, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 6),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: practised ? Colors.green : Colors.grey.shade200,
            border: isToday
                ? Border.all(color: Colors.deepOrange, width: 2)
                : null,
          ),
          child: practised
              ? const Icon(Icons.check, color: Colors.white, size: 20)
              : null,
        ),
      ],
    );
  }
}