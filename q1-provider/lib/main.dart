import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/quiz_provider.dart';
import 'screens/quiz_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => QuizProvider(),
      child: MaterialApp(
        title: 'Quiz Provider',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const QuizzPage(title: 'Questions/Réponses'),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
