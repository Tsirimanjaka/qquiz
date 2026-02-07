import 'package:flutter/material.dart';
import 'package:qquiz/screens/results_screen.dart';

import '../models/quiz_question.dart';
import '../widgets/animated_button.dart';
import '../widgets/progress_bar.dart';
import '../widgets/question_card.dart';

class QuizScreen extends StatefulWidget {
  final List<QuizQuestion> questions;
  final bool isRandomSession;

  const QuizScreen({
    super.key,
    required this.questions,
    this.isRandomSession = false,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  List<int?> _selectedAnswers = [];
  int _score = 0;
  bool _isAnswered = false;

  @override
  void initState() {
    super.initState();
    _selectedAnswers = List.filled(widget.questions.length, null);
  }

  void _answerQuestion(int answerIndex) {
    if (_isAnswered) return;

    setState(() {
      _selectedAnswers[_currentQuestionIndex] = answerIndex;
      _isAnswered = true;

      if (answerIndex == widget.questions[_currentQuestionIndex].correctAnswerIndex) {
        _score++;
      }
    });

    Future.delayed(const Duration(milliseconds: 1000), () {
      if (_currentQuestionIndex < widget.questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _isAnswered = false;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultsScreen(
              score: _score,
              totalQuestions: widget.questions.length,
              selectedAnswers: _selectedAnswers,
              questions: widget.questions,
              isRandomSession: widget.isRandomSession,
            ),
          ),
        );
      }
    });
  }

  void _skipQuestion() {
    if (_isAnswered) return;

    setState(() {
      _selectedAnswers[_currentQuestionIndex] = null;
      _isAnswered = true;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      if (_currentQuestionIndex < widget.questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _isAnswered = false;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultsScreen(
              score: _score,
              totalQuestions: widget.questions.length,
              selectedAnswers: _selectedAnswers,
              questions: widget.questions,
              isRandomSession: widget.isRandomSession,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / widget.questions.length;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isVerySmallScreen = screenWidth < 400;

    final sessionInfo = widget.isRandomSession
        ? 'Session aléatoire (${_currentQuestionIndex + 1}/${widget.questions.length})'
        : 'Question ${_currentQuestionIndex + 1}/${widget.questions.length}';

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade900,
              Colors.purple.shade800,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // En-tête
              Padding(
                padding: EdgeInsets.all(isSmallScreen ? 12.0 : 20.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: isSmallScreen ? 20.0 : 24.0,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            sessionInfo,
                            style: TextStyle(
                              fontSize: isSmallScreen ? 16.0 : 18.0,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: isSmallScreen ? 2.0 : 4.0),
                          Text(
                            'Score: $_score',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 14.0 : 16.0,
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                          if (widget.isRandomSession)
                            Padding(
                              padding: EdgeInsets.only(top: isSmallScreen ? 2.0 : 4.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.shuffle,
                                    size: isSmallScreen ? 12.0 : 14.0,
                                    color: Colors.white.withOpacity(0.6),
                                  ),
                                  SizedBox(width: isSmallScreen ? 2.0 : 4.0),
                                  Text(
                                    'Questions uniques',
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 10.0 : 12.0,
                                      color: Colors.white.withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.home,
                        color: Colors.white,
                        size: isSmallScreen ? 20.0 : 24.0,
                      ),
                      onPressed: () => Navigator.popUntil(
                        context,
                            (route) => route.isFirst,
                      ),
                    ),
                  ],
                ),
              ),

              // Barre de progression
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 12.0 : 20.0,
                  vertical: isSmallScreen ? 8.0 : 16.0,
                ),
                child: ProgressBar(progress: progress),
              ),

              // Question
              Expanded(
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.all(isSmallScreen ? 12.0 : 20.0),
                  child: QuestionCard(
                    question: question,
                    isAnswered: _isAnswered,
                    selectedAnswer: _selectedAnswers[_currentQuestionIndex],
                    onAnswerSelected: _answerQuestion,
                  ),
                ),
              ),

              // Boutons de navigation
              Padding(
                padding: EdgeInsets.all(isSmallScreen ? 12.0 : 20.0),
                child: isSmallScreen
                    ? Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: AnimatedButton(
                        text: 'PASSER CETTE QUESTION',
                        onPressed: _skipQuestion,
                        icon: Icons.skip_next,
                        isSecondary: true,
                      ),
                    ),
                    SizedBox(height: 12.0),
                    if (_isAnswered)
                      SizedBox(
                        width: double.infinity,
                        child: AnimatedButton(
                          text: _currentQuestionIndex < widget.questions.length - 1
                              ? 'QUESTION SUIVANTE'
                              : 'TERMINER LE QUIZ',
                          onPressed: () {
                            if (_currentQuestionIndex < widget.questions.length - 1) {
                              setState(() {
                                _currentQuestionIndex++;
                                _isAnswered = false;
                              });
                            } else {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ResultsScreen(
                                    score: _score,
                                    totalQuestions: widget.questions.length,
                                    selectedAnswers: _selectedAnswers,
                                    questions: widget.questions,
                                    isRandomSession: widget.isRandomSession,
                                  ),
                                ),
                              );
                            }
                          },
                          icon: _currentQuestionIndex < widget.questions.length - 1
                              ? Icons.arrow_forward
                              : Icons.done,
                        ),
                      ),
                  ],
                )
                    : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AnimatedButton(
                      text: 'Passer',
                      onPressed: _skipQuestion,
                      icon: Icons.skip_next,
                      isSecondary: true,
                    ),
                    if (_isAnswered)
                      AnimatedButton(
                        text: _currentQuestionIndex < widget.questions.length - 1
                            ? 'Suivant'
                            : 'Terminer',
                        onPressed: () {
                          if (_currentQuestionIndex < widget.questions.length - 1) {
                            setState(() {
                              _currentQuestionIndex++;
                              _isAnswered = false;
                            });
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ResultsScreen(
                                  score: _score,
                                  totalQuestions: widget.questions.length,
                                  selectedAnswers: _selectedAnswers,
                                  questions: widget.questions,
                                  isRandomSession: widget.isRandomSession,
                                ),
                              ),
                            );
                          }
                        },
                        icon: _currentQuestionIndex < widget.questions.length - 1
                            ? Icons.arrow_forward
                            : Icons.done,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}