import 'package:flutter/material.dart';
import 'data/questions.dart';
import 'models/personality.dart';
import 'screens/start_screen.dart';
import 'screens/question_screen.dart';
import 'screens/result_screen.dart';

void main() {
  runApp(const PersonalityTestApp());
}

class PersonalityTestApp extends StatefulWidget {
  const PersonalityTestApp({super.key});

  @override
  State<PersonalityTestApp> createState() => _PersonalityTestAppState();
}

class _PersonalityTestAppState extends State<PersonalityTestApp> {
  int currentQuestion = 0;

  Map<Personality, int> scores = {
    Personality.Thinker: 0,
    Personality.Feeler: 0,
    Personality.Planner: 0,
    Personality.Adventurer: 0,
  };

  bool started = false;

  void startTest() {
    setState(() {
      started = true;
      currentQuestion = 0;

      scores.updateAll((key, value) => 0);
    });
  }

  void answerSelected(int index) {
    final personality = questions[currentQuestion].answers[index].personality;
    scores[personality] = scores[personality]! + 1;

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      setState(() {
        currentQuestion++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: !started
          ? StartScreen(startTest: startTest)
          : currentQuestion < questions.length
              ? QuestionScreen(
                  question: questions[currentQuestion],
                  onAnswerSelected: answerSelected,
                  questionIndex: currentQuestion,
                  totalQuestions: questions.length,
                )
              : ResultScreen(
                  result: scores.entries
                      .reduce((a, b) => a.value >= b.value ? a : b)
                      .key,
                  restart: startTest,
                ),
    );
  }
}

