import 'package:flutter/material.dart';
import '../models/question.dart';

class QuestionScreen extends StatelessWidget {
  final Question question;
  final void Function(int) onAnswerSelected;
  final int questionIndex;
  final int totalQuestions;

  const QuestionScreen({
    super.key,
    required this.question,
    required this.onAnswerSelected,
    required this.questionIndex,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Question ${questionIndex + 1} / $totalQuestions",
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,    
            crossAxisAlignment: CrossAxisAlignment.stretch, 
            children: [
              Text(
                question.text,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22),
              ),

              const SizedBox(height: 40),

              for (int i = 0; i < question.answers.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),  
                  child: ElevatedButton(
                    onPressed: () => onAnswerSelected(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        question.answers[i].text,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}


