import 'package:material_ui/material_ui.dart';

import 'data/streak_repository.dart';
import 'logic/streak_controller.dart';
import 'ui/streak_screen.dart';

void main() => runApp(const StreakApp());

class StreakApp extends StatefulWidget {
  const StreakApp({super.key});

  @override
  State<StreakApp> createState() => _StreakAppState();
}

class _StreakAppState extends State<StreakApp> {
  late final StreakController _controller;

  @override
  void initState() {
    super.initState();
    _controller = StreakController(repository: FakeStreakRepository())..load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Streak Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.deepOrange, useMaterial3: true),
      home: StreakScreen(controller: _controller),
    );
  }
}