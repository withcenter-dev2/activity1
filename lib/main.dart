import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'router/app_router.dart';
import 'providers/quiz_state.dart';

void main() {
  runApp(const MyQuizApp());
}

class MyQuizApp extends StatelessWidget {
  const MyQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => QuizState(),
      child: MaterialApp.router(
        title: "Quiz App",
        theme: ThemeData(
          // colorScheme: colorScheme.fromSeed(seedColor: const ),
          // useMaterial3: true),
          colorScheme: ColorScheme.fromSeed(
            seedColor: Color.fromARGB(255, 143, 210, 240),
          ),
          useMaterial3: true,
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
