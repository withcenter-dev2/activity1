import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/questions.dart';
import '../providers/quiz_state.dart';
import '../router/app_router.dart';

class QuizListScreen extends StatefulWidget {
  const QuizListScreen({super.key});

  @override
  State<QuizListScreen> createState() => _QuezListScreenState();
}

class _QuezListScreenState extends State<QuizListScreen> {
  @override
  void initState() {
    super.initState();
    if (mounted) {
      debugPrint("display quiz screen");
    }
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('call UI here');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Are you ready for the Flutter exam?'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                 const SizedBox(height: 30),
            const Text(
              'Please read the note below',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
           
            const SizedBox(height: 30),
            Text(
              'note: once you start, you will see ${QuizData.questions.length} questions listed at the top.\n\n'
              'Each question has 4 options to choose from, and only one is the correct answer.\n\n'
              'When you choose an answer and click the Next button, you will be taken to the next question it will repeat until the next button changed to Submit.',
              style: const TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 92, 92, 92),
              ),          
            ),
            const SizedBox(height: 50),
            Center(
              child:
              Text('Goodluck!', style: const TextStyle(fontSize: 24)),
            ),
           
            // const SizedBox(height: 16),
            // Expanded(
            //   child: ListView.builder(
            //     itemCount: QuizData.questions.length,
            //     itemBuilder: (context, index) {
            //       final question = QuizData.questions[index];
            //       return Card(
            //         margin: const EdgeInsets.only(bottom: 8),
            //         child: ListTile(
            //           leading: CircleAvatar(
            //             child: Text('${question.id}'),
            //           ),
            //           title: Text(question.questionText),
            //           subtitle: Text(
            //             'Options: ${question.sampleAnswers.length} choices',
            //             style: const TextStyle(fontSize: 12),
            //           ),
            //         ),
            //       );
            //     },
            //   ),
            // ),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Reset quiz state and shuffle questions before starting
                  final quizState = Provider.of<QuizState>(context, listen: false);
                  quizState.resetQuiz();
                  // Navigate to first question using GoRouter
                  AppRouter.goToFirstQuestion(context);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Start Quiz',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
