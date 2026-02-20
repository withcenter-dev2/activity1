import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/questions.dart';
import '../providers/quiz_state.dart';
import '../router/app_router.dart';

// Screen to solve quiz questions one at a time
class SolveQuizScreen extends StatefulWidget {
  final int position;
  final int questionId;

  const SolveQuizScreen({super.key, required this.position, required this.questionId});

  @override
  State<SolveQuizScreen> createState() => _SolveQuizScreenState();
}

class _SolveQuizScreenState extends State<SolveQuizScreen> {
  
  Question? currentQuestion;
  int? selectedAnswerIndex;

  // initState - called when widget is inserted into widget tree (initialization)
  @override
  void initState() {
    super.initState();
    debugPrint(
      'SolveQuizScreen: initState called - Widget initialized for question ${widget.questionId}',
    );
    _loadQuestion();
  }

  // didChangeDependencies - called when dependencies change (render phase)
  // This is where we access Provider/InheritedWidgets safely
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    debugPrint('SolveQuizScreen: didChangeDependencies called');

    // Load saved answer from state if exists
    final quizState = Provider.of<QuizState>(context, listen: false);
    final savedAnswer = quizState.getAnswer(widget.questionId);
    if (savedAnswer != null && selectedAnswerIndex != savedAnswer) {
      setState(() {
        selectedAnswerIndex = savedAnswer;
      });
    }
  }

  // didUpdateWidget - called when widget configuration changes (render phase)
  @override
  void didUpdateWidget(SolveQuizScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    debugPrint(
      'SolveQuizScreen: didUpdateWidget called - Question ID changed from ${oldWidget.questionId} to ${widget.questionId}',
    );

    // If question ID changed, reload the question
    if (oldWidget.questionId != widget.questionId) {
      _loadQuestion();

      // Load saved answer for new question
      final quizState = Provider.of<QuizState>(context, listen: false);
      final savedAnswer = quizState.getAnswer(widget.questionId);
      setState(() {
        selectedAnswerIndex = savedAnswer;
      });
    }
  }

  // Load current question from data
  void _loadQuestion() {
    currentQuestion = QuizData.questions.firstWhere(
      (q) => q.id == widget.questionId,
    );
  }

  // Handle answer selection
  void _selectAnswer(int index) {
    print('Question ${widget.questionId}: selected answer index $index');
    setState(() {
      selectedAnswerIndex = index;
    });

    // Save answer to state using Provider
    final quizState = Provider.of<QuizState>(context, listen: false);
    quizState.saveAnswer(widget.questionId, index);
  }

  // Maximum number of questions to display
  static const int maxQuestions = 10;

  // Check if this is the last question
  bool get isLastQuestion => widget.position == maxQuestions;

  // Check if this is the first question
  bool get isFirstQuestion => widget.position == 1;

  // build - called to build the widget UI (render phase)

  @override
  Widget build(BuildContext context) {
    debugPrint(
      'SolveQuizScreen: build called - Building UI for position ${widget.position}, question ${widget.questionId}',
    );

    if (currentQuestion == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final progress = widget.position / maxQuestions;

    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${widget.position}'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            // Widget: IconButton for closing quiz
            // Method: AppRouter.goToHome() static method called
            // Variable: No variables modified in this handler
            // State: No state change, navigation triggers home route
            // Context: BuildContext from build method passed to router
            // Provider: No provider accessed directly in this handler
            // Route: / home route for returning to quiz list
            // Navigator: GoRouter navigation via context.go
            // BuildContext: build method context used for navigation
            AppRouter.goToHome(context);
          },
        ),
      ),
      body: Column(
        children: [
          // Progress bar
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[300],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Question ${widget.position} of $maxQuestions',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Question text
                  Card(
                    color: Colors.blue[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        currentQuestion!.questionText,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Select your answer:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 16),
                  // Answer options
                  Expanded(
                    child: ListView.builder(
                      itemCount: currentQuestion!.sampleAnswers.length,
                      itemBuilder: (context, index) {
                        final answer = currentQuestion!.sampleAnswers[index];
                        final isSelected = selectedAnswerIndex == index;

                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            // Widget: GestureDetector with behavior HitTestBehavior.opaque
                            // Method: print() called for logging, _selectAnswer() method invoked
                            // Variable: index parameter passed to _selectAnswer
                            // State: selectedAnswerIndex will change via setState in _selectAnswer
                            // Context: BuildContext from itemBuilder closure used implicitly
                            // Provider: QuizState accessed in _selectAnswer method
                            // Route: No route change on answer selection
                            // Navigator: No navigation on answer selection
                            // BuildContext: itemBuilder context available but not used directly
                            print('Card tapped for answer index $index');
                            _selectAnswer(index);
                          },
                          child: Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            color: isSelected ? Colors.blue[100] : Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                children: [
                                  Icon(
                                    isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                                    color: isSelected ? Colors.blue : Colors.grey,
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      answer,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Navigation buttons
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Previous button
                if (!isFirstQuestion)
                  ElevatedButton(
                    onPressed: () {
                      // Widget: ElevatedButton for Previous navigation
                      // Method: AppRouter.goToPreviousQuestion() static method called
                      // Variable: widget.position passed as currentPosition parameter
                      // State: No state change, navigation triggers new route
                      // Context: BuildContext from build method passed to router
                      // Provider: No provider accessed directly in this handler
                      // Route: /quiz/:position route with decremented position
                      // Navigator: GoRouter navigation via context.go
                      // BuildContext: build method context used for navigation
                      AppRouter.goToPreviousQuestion(
                        context,
                        widget.position,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Previous'),
                  )
                else
                  const SizedBox(width: 80),
                const Spacer(),
                // Next or Submit button
                if (isLastQuestion)
                  ElevatedButton(
                    onPressed: selectedAnswerIndex != null
                        ? () {
                            // Widget: ElevatedButton for Submit action
                            // Method: AppRouter.goToResults() static method called
                            // Variable: selectedAnswerIndex checked for null before navigation
                            // State: No state change, navigation triggers results route
                            // Context: BuildContext from build method passed to router
                            // Provider: No provider accessed directly in this handler
                            // Route: /results route for displaying quiz results
                            // Navigator: GoRouter navigation via context.go
                            // BuildContext: build method context used for navigation
                            AppRouter.goToResults(context);
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: const Text('Submit', style: TextStyle(fontSize: 16)),
                  )
                else
                  ElevatedButton(
                    onPressed: selectedAnswerIndex != null
                        ? () {
                            // Widget: ElevatedButton for Next navigation
                            // Method: AppRouter.goToNextQuestion() static method called
                            // Variable: widget.position and maxQuestions passed as parameters
                            // State: No state change, navigation triggers new route
                            // Context: BuildContext from build method passed to router
                            // Provider: No provider accessed directly in this handler
                            // Route: /quiz/:position route with incremented position
                            // Navigator: GoRouter navigation via context.go
                            // BuildContext: build method context used for navigation
                            AppRouter.goToNextQuestion(
                              context,
                              widget.position,
                              maxQuestions,
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Next'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  // dispose - called when widget is removed from widget tree (cleanup)
  @override
  void dispose() {
    debugPrint(
      'SolveQuizScreen: dispose called - Cleaning up resources for position ${widget.position}',
    );
    super.dispose();
  }
}
