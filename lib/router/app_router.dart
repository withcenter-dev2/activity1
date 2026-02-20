import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/quiz_state.dart';
import '../screens/quiz_list_screen.dart';
import '../screens/solve_quiz_screen.dart';
import '../screens/results_screen.dart';

// GoRouter configuration for navigation
//
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // Home/Quiz List route
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const QuizListScreen(),
      ),
      // Solve Quiz route - shows one question at a time based on position
      GoRoute(
        path: '/quiz/:position',
        name: 'quiz',
        builder: (context, state) {
          final position = int.parse(state.pathParameters['position']!);
          final quizState = Provider.of<QuizState>(context, listen: false);
          final questionId = quizState.getQuestionIdAt(position - 1);
          return SolveQuizScreen(position: position, questionId: questionId);
        },
      ),
      // Results route - shows statistics
      GoRoute(
        path: '/results',
        name: 'results',
        builder: (context, state) => const ResultsScreen(),
      ),
    ],
  );

  // Helper method to navigate to results
  static void goToResults(BuildContext context) {
    context.go('/results');
  }

  // Helper method to navigate to home
  static void goToHome(BuildContext context) {
    context.go('/');
  }

  // Helper method to navigate to quiz at specific position in shuffled order
  static void goToQuizPosition(BuildContext context, int position) {
    context.go('/quiz/$position');
  }

  // Helper method to navigate to first question
  static void goToFirstQuestion(BuildContext context) {
    context.go('/quiz/1');
  }

  // Helper method to navigate to next question
  static void goToNextQuestion(BuildContext context, int currentPosition, int totalQuestions) {
    final nextPosition = currentPosition + 1;
    if (nextPosition <= totalQuestions) {
      goToQuizPosition(context, nextPosition);
    } else {
      goToResults(context);
    }
  }

  // Helper method to navigate to previous question
  static void goToPreviousQuestion(BuildContext context, int currentPosition) {
    final prevPosition = currentPosition - 1;
    if (prevPosition >= 1) {
      goToQuizPosition(context, prevPosition);
    }
  }
}
