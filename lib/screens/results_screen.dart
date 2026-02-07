import 'package:flutter/material.dart';
import 'package:qquiz/screens/quiz_screen.dart';

import '../models/quiz_question.dart';
import '../widgets/animated_button.dart';
import '../widgets/confetti_effect.dart';
import 'home_screen.dart';

class ResultsScreen extends StatefulWidget {
  final int score;
  final int totalQuestions;
  final List<int?> selectedAnswers;
  final List<QuizQuestion> questions;
  final bool isRandomSession;

  const ResultsScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.selectedAnswers,
    required this.questions,
    this.isRandomSession = false,
  });

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  late double _percentage;
  bool _showReview = false;

  @override
  void initState() {
    super.initState();
    _percentage = (widget.score / widget.totalQuestions) * 100;

    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 600;
    final isVerySmallScreen = screenWidth < 400;

    return Scaffold(
      body: Container(
        width: double.infinity,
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
        child: Stack(
          children: [
            if (_percentage >= 70) const ConfettiEffect(),

            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Container(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(isSmallScreen ? 16.0 : 24.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Indication de session aléatoire
                            if (widget.isRandomSession)
                              FadeTransition(
                                opacity: _opacityAnimation,
                                child: Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isSmallScreen ? 12.0 : 16.0,
                                    vertical: isSmallScreen ? 6.0 : 8.0,
                                  ),
                                  margin: EdgeInsets.only(bottom: isSmallScreen ? 10.0 : 20.0),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.shuffle,
                                        size: isSmallScreen ? 14.0 : 16.0,
                                        color: Colors.white.withOpacity(0.8),
                                      ),
                                      SizedBox(width: isSmallScreen ? 6.0 : 8.0),
                                      Flexible(
                                        child: Text(
                                          'Session aléatoire - ${widget.totalQuestions} questions uniques',
                                          style: TextStyle(
                                            color: Colors.white.withOpacity(0.8),
                                            fontSize: isSmallScreen ? 10.0 : 12.0,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                            SizedBox(height: isSmallScreen ? 10.0 : 20.0),

                            // Cercle résultat
                            ScaleTransition(
                              scale: _scaleAnimation,
                              child: Container(
                                width: isVerySmallScreen
                                    ? screenWidth * 0.6
                                    : isSmallScreen
                                    ? screenWidth * 0.5
                                    : 200,
                                height: isVerySmallScreen
                                    ? screenWidth * 0.6
                                    : isSmallScreen
                                    ? screenWidth * 0.5
                                    : 200,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      Colors.white.withOpacity(0.3),
                                      Colors.transparent,
                                    ],
                                  ),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.5),
                                    width: isSmallScreen ? 3.0 : 4.0,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 20,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '$_percentage%',
                                        style: TextStyle(
                                          fontSize: isVerySmallScreen
                                              ? 32.0
                                              : isSmallScreen
                                              ? 40.0
                                              : 48.0,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                      SizedBox(height: isSmallScreen ? 4.0 : 8.0),
                                      Text(
                                        '${widget.score}/${widget.totalQuestions}',
                                        style: TextStyle(
                                          fontSize: isVerySmallScreen
                                              ? 16.0
                                              : isSmallScreen
                                              ? 20.0
                                              : 24.0,
                                          color: Colors.white.withOpacity(0.8),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: isSmallScreen ? 20.0 : 30.0),

                            // Titre résultat
                            FadeTransition(
                              opacity: _opacityAnimation,
                              child: SizedBox(
                                width: double.infinity,
                                child: Column(
                                  children: [
                                    Text(
                                      _getResultTitle(),
                                      style: TextStyle(
                                        fontSize: isVerySmallScreen
                                            ? 24.0
                                            : isSmallScreen
                                            ? 30.0
                                            : 36.0,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        fontFamily: 'Poppins',
                                      ),
                                      textAlign: TextAlign.center,
                                    ),

                                    SizedBox(height: isSmallScreen ? 8.0 : 16.0),

                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: isSmallScreen ? 8.0 : 0.0,
                                      ),
                                      child: Text(
                                        _getResultSubtitle(),
                                        style: TextStyle(
                                          fontSize: isVerySmallScreen
                                              ? 14.0
                                              : isSmallScreen
                                              ? 16.0
                                              : 18.0,
                                          color: Colors.white.withOpacity(0.8),
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: isSmallScreen ? 30.0 : 40.0),

                            // Boutons principaux
                            FadeTransition(
                              opacity: _opacityAnimation,
                              child: SizedBox(
                                width: double.infinity,
                                child: Column(
                                  children: [
                                    // Bouton Nouvelle Session
                                    Container(
                                      width: isSmallScreen
                                          ? double.infinity
                                          : null,
                                      alignment: isSmallScreen
                                          ? Alignment.center
                                          : null,
                                      child: AnimatedButton(
                                        text: 'NOUVELLE SESSION',
                                        onPressed: () {
                                          Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => QuizScreen(
                                                questions: widget.questions,
                                                isRandomSession: widget.isRandomSession,
                                              ),
                                            ),
                                          );
                                        },
                                        icon: Icons.replay,
                                      ),
                                    ),

                                    SizedBox(height: isSmallScreen ? 12.0 : 16.0),

                                    // Boutons secondaires
                                    if (isSmallScreen)
                                      Column(
                                        children: [
                                          SizedBox(
                                            width: double.infinity,
                                            child: AnimatedButton(
                                              text: _showReview ? 'CACHER RÉVISION' : 'RÉVISER RÉPONSES',
                                              onPressed: () {
                                                setState(() {
                                                  _showReview = !_showReview;
                                                });
                                              },
                                              icon: _showReview ? Icons.visibility_off : Icons.list,
                                              isSecondary: true,
                                            ),
                                          ),
                                          SizedBox(height: 12.0),
                                          SizedBox(
                                            width: double.infinity,
                                            child: AnimatedButton(
                                              text: 'RETOUR À L\'ACCUEIL',
                                              onPressed: () {
                                                Navigator.pushAndRemoveUntil(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const HomeScreen(),
                                                  ),
                                                      (route) => false,
                                                );
                                              },
                                              icon: Icons.home,
                                              isSecondary: true,
                                            ),
                                          ),
                                        ],
                                      )
                                    else
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          AnimatedButton(
                                            text: _showReview ? 'CACHER RÉVISION' : 'RÉVISER',
                                            onPressed: () {
                                              setState(() {
                                                _showReview = !_showReview;
                                              });
                                            },
                                            icon: _showReview ? Icons.visibility_off : Icons.list,
                                            isSecondary: true,
                                          ),

                                          SizedBox(width: 16.0),

                                          AnimatedButton(
                                            text: 'ACCUEIL',
                                            onPressed: () {
                                              Navigator.pushAndRemoveUntil(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => const HomeScreen(),
                                                ),
                                                    (route) => false,
                                              );
                                            },
                                            icon: Icons.home,
                                            isSecondary: true,
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),

                            // Section révision
                            if (_showReview) ...[
                              SizedBox(height: isSmallScreen ? 16.0 : 20.0),
                              _buildReviewSection(isSmallScreen, isVerySmallScreen),
                            ],

                            // Espacement pour le bas de l'écran
                            SizedBox(height: isSmallScreen ? 20.0 : 30.0),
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
    );
  }

  String _getResultTitle() {
    if (_percentage >= 90) return 'EXCELLENT! 🏆';
    if (_percentage >= 70) return 'TRÈS BIEN! 🎯';
    if (_percentage >= 50) return 'PAS MAL! 👍';
    return 'CONTINUEZ! 📚';
  }

  String _getResultSubtitle() {
    if (_percentage >= 90) return 'Performance exceptionnelle!';
    if (_percentage >= 70) return 'Vous maîtrisez bien le sujet!';
    if (_percentage >= 50) return 'Bon travail, continuez!';
    return 'Révisez et réessayez!';
  }

  Widget _buildReviewSection(bool isSmallScreen, bool isVerySmallScreen) {
    final maxReviewHeight = isVerySmallScreen
        ? 180.0
        : isSmallScreen
        ? 250.0
        : 300.0;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(isSmallScreen ? 12.0 : 16.0),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête de la section
          Padding(
            padding: EdgeInsets.all(isSmallScreen ? 12.0 : 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Résumé des Réponses:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isSmallScreen ? 16.0 : 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: isSmallScreen ? 8.0 : 12.0),

                // Indicateurs correct/incorrect
                if (isSmallScreen)
                  Column(
                    children: [
                      _buildResultIndicator(true, 'Correctes: ${widget.score}', isSmallScreen),
                      SizedBox(height: 8.0),
                      _buildResultIndicator(false, 'Incorrectes: ${widget.totalQuestions - widget.score}', isSmallScreen),
                    ],
                  )
                else
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 8.0,
                    children: [
                      _buildResultIndicator(true, 'Correctes: ${widget.score}', isSmallScreen),
                      _buildResultIndicator(false, 'Incorrectes: ${widget.totalQuestions - widget.score}', isSmallScreen),
                    ],
                  ),
              ],
            ),
          ),

          // Séparateur
          Container(
            height: 1.0,
            color: Colors.white.withOpacity(0.2),
          ),

          // Liste des questions avec SCROLL
          SizedBox(
            height: maxReviewHeight,
            child: Scrollbar(
              thumbVisibility: true,
              child: ListView.builder(
                physics: const ClampingScrollPhysics(),
                padding: EdgeInsets.all(isSmallScreen ? 8.0 : 12.0),
                itemCount: widget.questions.length,
                itemBuilder: (context, index) {
                  final isCorrect = widget.selectedAnswers[index] ==
                      widget.questions[index].correctAnswerIndex;

                  return Container(
                    margin: EdgeInsets.only(bottom: isSmallScreen ? 8.0 : 10.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: isSmallScreen ? 8.0 : 12.0,
                        vertical: isSmallScreen ? 6.0 : 8.0,
                      ),
                      minLeadingWidth: 0,
                      leading: Container(
                        width: isSmallScreen ? 32.0 : 36.0,
                        height: isSmallScreen ? 32.0 : 36.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isCorrect ? Colors.green : Colors.red,
                          boxShadow: [
                            BoxShadow(
                              color: isCorrect ? Colors.green.withOpacity(0.5) : Colors.red.withOpacity(0.5),
                              blurRadius: 4.0,
                              spreadRadius: 1.0,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: isSmallScreen ? 13.0 : 15.0,
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        widget.questions[index].question,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isSmallScreen ? 13.0 : 15.0,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Icon(
                        isCorrect ? Icons.check_circle : Icons.cancel,
                        color: isCorrect ? Colors.green : Colors.red,
                        size: isSmallScreen ? 20.0 : 24.0,
                      ),
                      onTap: () {
                        _showQuestionDetails(context, index, isSmallScreen);
                      },
                    ),
                  );
                },
              ),
            ),
          ),

          // Note sur le scroll
          Padding(
            padding: EdgeInsets.all(isSmallScreen ? 8.0 : 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.touch_app,
                  size: 14.0,
                  color: Colors.white.withOpacity(0.5),
                ),
                SizedBox(width: 6.0),
                Text(
                  'Touchez une question pour les détails',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: isSmallScreen ? 10.0 : 12.0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultIndicator(bool isCorrect, String text, bool isSmallScreen) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 8.0 : 10.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: isCorrect ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: isSmallScreen ? 18.0 : 22.0,
            height: isSmallScreen ? 18.0 : 22.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCorrect ? Colors.green : Colors.red,
              boxShadow: [
                BoxShadow(
                  color: isCorrect ? Colors.green.withOpacity(0.5) : Colors.red.withOpacity(0.5),
                  blurRadius: 3.0,
                ),
              ],
            ),
          ),
          SizedBox(width: isSmallScreen ? 8.0 : 10.0),
          Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmallScreen ? 13.0 : 15.0,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showQuestionDetails(BuildContext context, int index, bool isSmallScreen) {
    final question = widget.questions[index];
    final userAnswer = widget.selectedAnswers[index];
    final isCorrect = userAnswer == question.correctAnswerIndex;
    final correctAnswer = question.options[question.correctAnswerIndex];

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Color(0xFF1A1A2E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
            side: BorderSide(
              color: Colors.white.withOpacity(0.2),
              width: 1.0,
            ),
          ),
          elevation: 20,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: 500,
              maxHeight: MediaQuery.of(context).size.height * 0.8,
            ),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.all(isSmallScreen ? 20.0 : 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // En-tête avec statut
                    Container(
                      padding: EdgeInsets.all(isSmallScreen ? 12.0 : 16.0),
                      decoration: BoxDecoration(
                        color: isCorrect
                            ? Colors.green.withOpacity(0.15)
                            : Colors.red.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: isCorrect
                              ? Colors.green.withOpacity(0.3)
                              : Colors.red.withOpacity(0.3),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Question ${index + 1}',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 16.0 : 18.0,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                ),
                                SizedBox(height: 4.0),
                                Text(
                                  '${question.category ?? 'Général'}',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 12.0 : 14.0,
                                    color: Colors.white.withOpacity(0.6),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isSmallScreen ? 12.0 : 16.0,
                              vertical: isSmallScreen ? 6.0 : 8.0,
                            ),
                            decoration: BoxDecoration(
                              color: isCorrect ? Colors.green : Colors.red,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: [
                                BoxShadow(
                                  color: isCorrect
                                      ? Colors.green.withOpacity(0.4)
                                      : Colors.red.withOpacity(0.4),
                                  blurRadius: 8.0,
                                  spreadRadius: 2.0,
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  isCorrect ? Icons.check : Icons.close,
                                  color: Colors.white,
                                  size: isSmallScreen ? 14.0 : 16.0,
                                ),
                                SizedBox(width: 6.0),
                                Text(
                                  isCorrect ? 'CORRECT' : 'INCORRECT',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: isSmallScreen ? 12.0 : 14.0,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.0),

                    // Question
                    Text(
                      '❓ Question:',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 14.0 : 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),

                    SizedBox(height: 8.0),

                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isSmallScreen ? 14.0 : 18.0),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      child: Text(
                        question.question,
                        style: TextStyle(
                          fontSize: isSmallScreen ? 16.0 : 18.0,
                          color: Colors.white.withOpacity(0.95),
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                      ),
                    ),

                    SizedBox(height: 28.0),

                    // Options
                    Text(
                      '📋 Options:',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 14.0 : 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),

                    SizedBox(height: 12.0),

                    ...question.options.asMap().entries.map((entry) {
                      final optionIndex = entry.key;
                      final optionText = entry.value;
                      final isUserChoice = userAnswer == optionIndex;
                      final isCorrectOption = optionIndex == question.correctAnswerIndex;

                      Color backgroundColor;
                      Color borderColor;
                      Color textColor;
                      IconData? iconData;
                      Color iconColor;
                      String prefixText;

                      if (isCorrectOption) {
                        backgroundColor = Colors.green.withOpacity(0.15);
                        borderColor = Colors.green;
                        textColor = Colors.green.shade200;
                        iconData = Icons.check_circle;
                        iconColor = Colors.green;
                        prefixText = '✅ Bonne réponse';
                      } else if (isUserChoice && !isCorrectOption) {
                        backgroundColor = Colors.red.withOpacity(0.15);
                        borderColor = Colors.red;
                        textColor = Colors.red.shade200;
                        iconData = Icons.cancel;
                        iconColor = Colors.red;
                        prefixText = '❌ Votre réponse';
                      } else {
                        backgroundColor = Colors.white.withOpacity(0.05);
                        borderColor = Colors.white.withOpacity(0.2);
                        textColor = Colors.white.withOpacity(0.7);
                        iconData = null;
                        iconColor = Colors.transparent;
                        prefixText = '';
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (prefixText.isNotEmpty)
                            Padding(
                              padding: EdgeInsets.only(bottom: 6.0, left: 4.0),
                              child: Text(
                                prefixText,
                                style: TextStyle(
                                  color: iconColor,
                                  fontSize: isSmallScreen ? 12.0 : 13.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                          Container(
                            margin: EdgeInsets.only(bottom: 12.0),
                            padding: EdgeInsets.all(isSmallScreen ? 14.0 : 16.0),
                            decoration: BoxDecoration(
                              color: backgroundColor,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: borderColor,
                                width: isUserChoice || isCorrectOption ? 2.0 : 1.0,
                              ),
                              boxShadow: [
                                if (isUserChoice || isCorrectOption)
                                  BoxShadow(
                                    color: borderColor.withOpacity(0.3),
                                    blurRadius: 8.0,
                                    spreadRadius: 1.0,
                                  ),
                              ],
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Lettre de l'option
                                Container(
                                  width: isSmallScreen ? 32.0 : 36.0,
                                  height: isSmallScreen ? 32.0 : 36.0,
                                  decoration: BoxDecoration(
                                    color: isCorrectOption
                                        ? Colors.green
                                        : isUserChoice
                                        ? Colors.red
                                        : Colors.blueGrey.withOpacity(0.3),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isCorrectOption
                                          ? Colors.green.shade300
                                          : isUserChoice
                                          ? Colors.red.shade300
                                          : Colors.white.withOpacity(0.3),
                                      width: 2.0,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      String.fromCharCode(65 + optionIndex),
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: isSmallScreen ? 14.0 : 16.0,
                                      ),
                                    ),
                                  ),
                                ),

                                SizedBox(width: isSmallScreen ? 12.0 : 16.0),

                                // Texte de l'option
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        optionText,
                                        style: TextStyle(
                                          color: textColor,
                                          fontSize: isSmallScreen ? 15.0 : 17.0,
                                          fontWeight: FontWeight.w500,
                                          height: 1.4,
                                        ),
                                      ),

                                      // Explication (uniquement pour la bonne réponse)
                                      if (isCorrectOption && !isCorrect)
                                        Padding(
                                          padding: EdgeInsets.only(top: 8.0),
                                          child: Text(
                                            '💡 Cette était la bonne réponse',
                                            style: TextStyle(
                                              color: Colors.yellowAccent.withOpacity(0.9),
                                              fontSize: isSmallScreen ? 12.0 : 14.0,
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),

                                // Icône
                                if (iconData != null)
                                  Icon(
                                    iconData,
                                    color: iconColor,
                                    size: isSmallScreen ? 24.0 : 28.0,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),

                    SizedBox(height: 28.0),

                    // Résumé de la réponse
                    Container(
                      padding: EdgeInsets.all(isSmallScreen ? 16.0 : 20.0),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.blue.withOpacity(0.15),
                            Colors.purple.withOpacity(0.15),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '📊 Résultat:',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 14.0 : 16.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          SizedBox(height: 12.0),

                          Row(
                            children: [
                              Container(
                                width: isSmallScreen ? 100.0 : 120.0,
                                padding: EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                  color: isCorrect ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8.0),
                                  border: Border.all(
                                    color: isCorrect ? Colors.green : Colors.red,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'VOTRE CHOIX',
                                      style: TextStyle(
                                        color: isCorrect ? Colors.green : Colors.red,
                                        fontSize: isSmallScreen ? 10.0 : 12.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 4.0),
                                    Text(
                                      userAnswer != null
                                          ? String.fromCharCode(65 + userAnswer!)
                                          : 'Aucun',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: isSmallScreen ? 18.0 : 22.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(width: 16.0),

                              Container(
                                width: isSmallScreen ? 100.0 : 120.0,
                                padding: EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8.0),
                                  border: Border.all(
                                    color: Colors.green,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'BONNE RÉPONSE',
                                      style: TextStyle(
                                        color: Colors.green,
                                        fontSize: isSmallScreen ? 10.0 : 12.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 4.0),
                                    Text(
                                      String.fromCharCode(65 + question.correctAnswerIndex),
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: isSmallScreen ? 18.0 : 22.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 12.0),

                          Text(
                            isCorrect
                                ? '🎉 Excellent! Vous avez choisi la bonne réponse.'
                                : '📝 La bonne réponse était: "$correctAnswer"',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: isSmallScreen ? 13.0 : 15.0,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 28.0),

                    // Boutons d'action
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.white.withOpacity(0.1),
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.0,
                                vertical: isSmallScreen ? 12.0 : 14.0,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                side: BorderSide(
                                  color: Colors.white.withOpacity(0.3),
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.close,
                                  color: Colors.white.withOpacity(0.8),
                                  size: isSmallScreen ? 16.0 : 18.0,
                                ),
                                SizedBox(width: 8.0),
                                Text(
                                  'FERMER',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontWeight: FontWeight.bold,
                                    fontSize: isSmallScreen ? 14.0 : 16.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(width: 12.0),

                        Expanded(
                          child: TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              if (index < widget.questions.length - 1) {
                                _showQuestionDetails(context, index + 1, isSmallScreen);
                              }
                            },
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.0,
                                vertical: isSmallScreen ? 12.0 : 14.0,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'SUIVANTE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: isSmallScreen ? 14.0 : 16.0,
                                  ),
                                ),
                                SizedBox(width: 8.0),
                                Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                  size: isSmallScreen ? 16.0 : 18.0,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}