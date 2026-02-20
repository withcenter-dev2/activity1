import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/questions.dart';

// Quiz state managed by ValueNotifier for simple state management
class QuizState extends ValueNotifier<QuizStateData> {
  QuizState() : super(QuizStateData());

  // Maximum number of questions per quiz
  static const int maxQuestions = 10;

  // Get shuffled question order (limited to maxQuestions)
  List<int> get questionOrder => value.questionOrder;

  // Initialize or reshuffle questions
  void shuffleQuestions() {
    final order = List<int>.generate(maxQuestions, (i) => i + 1);
    order.shuffle(Random());
    value = value.copyWith(questionOrder: order);
  }

  // Get question ID at specific position
  int getQuestionIdAt(int position) {
    return value.questionOrder[position];
  }

  // Save user's answer for a specific question
  void saveAnswer(int questionId, int selectedAnswerIndex) {
    final currentAnswers = Map<int, int>.from(value.selectedAnswers);
    currentAnswers[questionId] = selectedAnswerIndex;
    value = value.copyWith(selectedAnswers: currentAnswers);
  }

  // Get selected answer for a question
  int? getAnswer(int questionId) {
    return value.selectedAnswers[questionId];
  }

  // Check if all questions are answered
  bool areAllQuestionsAnswered() {
    return value.selectedAnswers.length == maxQuestions;
  }

  // Calculate total score based on shuffled order
  int calculateScore() {
    int score = 0;
    for (final question in QuizData.questions) {
      final selectedAnswer = value.selectedAnswers[question.id];
      if (selectedAnswer != null && selectedAnswer == question.correctAnswerIndex) {
        score++;
      }
    }
    return score;
  }

  // Get number of correct answers
  int getCorrectCount() {
    return calculateScore();
  }

  // Reset quiz to start over with new random order
  void resetQuiz() {
    final order = List<int>.generate(maxQuestions, (i) => i + 1);
    order.shuffle(Random());
    value = QuizStateData(questionOrder: order);
  }

  // Check if specific question was answered correctly
  bool isQuestionCorrect(int questionId) {
    final question = QuizData.questions.firstWhere((q) => q.id == questionId);
    final selectedAnswer = value.selectedAnswers[questionId];
    return selectedAnswer != null && selectedAnswer == question.correctAnswerIndex;
  }
}

// Immutable data class for quiz state
class QuizStateData {
  final Map<int, int> selectedAnswers;
  final List<int> questionOrder;

  QuizStateData({
    Map<int, int>? selectedAnswers,
    List<int>? questionOrder,
  })  : selectedAnswers = selectedAnswers ?? {},
        questionOrder = questionOrder ?? List<int>.generate(QuizState.maxQuestions, (i) => i + 1);

  QuizStateData copyWith({
    Map<int, int>? selectedAnswers,
    List<int>? questionOrder,
  }) {
    return QuizStateData(
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      questionOrder: questionOrder ?? this.questionOrder,
    );
  }
}
