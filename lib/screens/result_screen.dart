import 'package:flutter/material.dart';
import '../models/personality.dart';

class ResultScreen extends StatelessWidget {
  final Personality result;
  final VoidCallback restart;

  ResultScreen({super.key, required this.result, required this.restart});

  final Map<Personality, String> messages = {
    Personality.Feeler:
        "You are a Feeler — Empathetic, warm, and guided by emotion.",
    Personality.Thinker:
        "You are a Thinker — Logical, curious, and focused on ideas.",
    Personality.Planner:
        "You are a Planner — Organized, strategic, and goal-oriented.",
    Personality.Adventurer:
        "You are an Adventurer — Spontaneous, bold, and always exploring.",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              messages[result]!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: restart,
              child: const Text("Restart Test"),
            )
          ],
        ),
      ),
    );
  }
}
