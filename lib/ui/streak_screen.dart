import 'package:material_ui/material_ui.dart';

import '../logic/streak_controller.dart';
import 'streak_card.dart';

class StreakScreen extends StatelessWidget {
  const StreakScreen({super.key, required this.controller});

  final StreakController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Streak')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListenableBuilder(
            listenable: controller,
            builder: (context, _) {
              final summary = controller.summary;

              if (summary == null) {
                if (controller.isLoading) {
                  return const CircularProgressIndicator();
                }
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(controller.error ?? 'Something went wrong.'),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: controller.load,
                      child: const Text('Try again'),
                    ),
                  ],
                );
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StreakCard(
                      summary: summary,
                      isSaving: controller.isSaving,
                      onPractised: controller.markPractisedToday,
                    ),
                    if (controller.error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          controller.error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}