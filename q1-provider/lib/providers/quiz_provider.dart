import 'package:flutter/material.dart';
import '../models/question.dart';

class QuizProvider with ChangeNotifier {
  final List<Question> _questions = [
    Question(questionText: "La France est en Europe ?", isCorrect: true, imagePath: 'assets/images/france.jpg'),
    Question(questionText: "Le ciel est vert ?", isCorrect: false, imagePath: 'assets/images/ciel.jpg'),
    Question(questionText: "Flutter est développé par Google ?", isCorrect: true, imagePath: 'assets/images/Flutter.jpg'),
    Question(questionText: "La terre est plate ?", isCorrect: false, imagePath: 'assets/images/terre.webp'),
  ];

  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isQuizFinished = false;

  List<Question> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  int get score => _score;
  bool get isQuizFinished => _isQuizFinished;
  Question get currentQuestion => _questions[_currentQuestionIndex];

  void checkAnswer(bool userChoice) {
    if (_isQuizFinished) return;

    bool correctAnswer = _questions[_currentQuestionIndex].isCorrect;

    if (userChoice == correctAnswer) {
      _score++;
    }

    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
    } else {
      _isQuizFinished = true;
    }
    notifyListeners();
  }

  void resetQuiz() {
    _currentQuestionIndex = 0;
    _score = 0;
    _isQuizFinished = false;
    notifyListeners();
  }
}
