import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/questions.dart';
import '../providers/quiz_state.dart';
import '../router/app_router.dart';

// Screen to display quiz results and statistics
class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  int totalScore = 0;
  int correctCount = 0;
  int totalQuestions = QuizState.maxQuestions;

  // initState - called when widget is inserted into widget tree (initialization)
  @override
  void initState() {
    super.initState();
    debugPrint('ResultsScreen: initState called - Widget initialized');
  }

  // didChangeDependencies - called when dependencies change (render phase)
  // This is where we access Provider/InheritedWidgets safely
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    debugPrint('ResultsScreen: didChangeDependencies called');

    // Calculate score from Provider state
    final quizState = Provider.of<QuizState>(context, listen: false);
    setState(() {
      correctCount = quizState.getCorrectCount();
      totalScore = correctCount;
    });
  }

  // didUpdateWidget - called when widget configuration changes (render phase)
  @override
  void didUpdateWidget(ResultsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    debugPrint('ResultsScreen: didUpdateWidget called - Widget updated');
  }

  // Get color based on score percentage
  Color _getScoreColor() {
    final percentage = totalScore / totalQuestions;
    if (percentage >= 0.8) {
      return Colors.green;
    } else if (percentage >= 0.5) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  // Get message based on score
  //
  String _getScoreMessage() {
    final percentage = totalScore / totalQuestions;
    if (percentage >= 0.8) {
      return 'Excellent!';
    } else if (percentage >= 0.5) {
      return 'Good job!';
    } else {
      return 'Keep practicing!';
    }
  }

  // build - called to build the widget UI (render phase)
  @override
  Widget build(BuildContext context) {
    debugPrint('ResultsScreen: build called - Building UI');

    final quizState = Provider.of<QuizState>(context);
    final percentage = totalQuestions > 0
        ? (totalScore / totalQuestions * 100)
        : 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Score card
            Card(
              color: _getScoreColor().withValues(alpha: 0.1),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Text(
                      _getScoreMessage(),
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: _getScoreColor(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '$totalScore / $totalQuestions',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${percentage.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 24,
                        color: _getScoreColor(),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Statistics
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Statistics',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Correct',
                    correctCount.toString(),
                    Colors.green,
                  ),
                ),
                // const SizedBox(width: 12),
                // Expanded(
                //   child: _buildStatCard(
                //     'Incorrect',
                //     (totalQuestions - correctCount).toString(),
                //     Colors.red,
                //   ),
                // ),
              ],
            ),
            const SizedBox(height: 24),
            // Questions review - only show questions that were asked
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Question Review',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: quizState.questionOrder.length,
              itemBuilder: (context, index) {
                final questionId = quizState.questionOrder[index];
                final question = QuizData.questions.firstWhere(
                  (q) => q.id == questionId,
                );
                final isCorrect = quizState.isQuestionCorrect(questionId);
                final selectedAnswer = quizState.getAnswer(questionId);
                final correctAnswer =
                    question.sampleAnswers[question.correctAnswerIndex];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: isCorrect ? Colors.green[50] : Colors.red[50],
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isCorrect ? Icons.check_circle : Icons.cancel,
                              color: isCorrect ? Colors.green : Colors.red,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Q${question.id}: ${question.questionText}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Correct Answer: $correctAnswer',
                          style: TextStyle(
                            color: Colors.green[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (selectedAnswer != null && !isCorrect)
                          Text(
                            'Your Answer: ${question.sampleAnswers[selectedAnswer]}',
                            style: TextStyle(
                              color: Colors.red[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        if (selectedAnswer == null)
                          const Text(
                            'Your Answer: Not answered',
                            style: TextStyle(
                              color: Colors.grey,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            // Restart button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Reset quiz state using Provider
                  quizState.resetQuiz();
                  // Navigate to home using GoRouter
                  AppRouter.goToHome(context);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Try Again', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget to build statistic cards
  Widget _buildStatCard(String title, String value, Color color) {
    return Card(
      color: color.withValues(alpha: 0.1),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // dispose - called when widget is removed from widget tree (cleanup)
  @override
  void dispose() {
    debugPrint('ResultsScreen: dispose called - Cleaning up resources');
    super.dispose();
  }
}
