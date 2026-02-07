import 'package:flutter/material.dart';
import 'package:qquiz/screens/quiz_screen.dart';

import '../services/quiz_session_service.dart';
import '../utils/quiz_data.dart';
import '../widgets/animated_button.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late QuizSessionService _sessionService;

  @override
  void initState() {
    super.initState();
    _sessionService = QuizSessionService();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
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
    final stats = _sessionService.getSessionStats();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isVerySmallScreen = screenWidth < 400;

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
                        ScaleTransition(
                          scale: _scaleAnimation,
                          child: Container(
                            padding: EdgeInsets.all(isSmallScreen ? 16.0 : 24.0),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: isSmallScreen ? 2.0 : 3.0,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.quiz,
                              size: isVerySmallScreen ? 80.0 : isSmallScreen ? 100.0 : 120.0,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        SizedBox(height: isSmallScreen ? 20.0 : 40.0),

                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: SizedBox(
                            width: double.infinity,
                            child: Column(
                              children: [
                                Text(
                                  'QUIZ COMPLET',
                                  style: TextStyle(
                                    fontSize: isVerySmallScreen
                                        ? 28.0
                                        : isSmallScreen
                                        ? 34.0
                                        : 42.0,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: 'Poppins',
                                    letterSpacing: isSmallScreen ? 1.0 : 2.0,
                                  ),
                                  textAlign: TextAlign.center,
                                ),

                                SizedBox(height: isSmallScreen ? 12.0 : 16.0),

                                Text(
                                  '${allQuestions.length} Questions Disponibles',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 18.0 : 24.0,
                                    color: Colors.white.withOpacity(0.8),
                                    fontFamily: 'Poppins',
                                  ),
                                  textAlign: TextAlign.center,
                                ),

                                SizedBox(height: isSmallScreen ? 6.0 : 8.0),

                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isSmallScreen ? 8.0 : 0.0,
                                  ),
                                  child: Text(
                                    '20 questions aléatoires par session',
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 14.0 : 16.0,
                                      color: Colors.white.withOpacity(0.7),
                                      fontFamily: 'Poppins',
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),

                                SizedBox(height: isSmallScreen ? 4.0 : 4.0),

                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isSmallScreen ? 8.0 : 0.0,
                                  ),
                                  child: Text(
                                    'Algorithme anti-répétition activé',
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 12.0 : 14.0,
                                      color: Colors.greenAccent.withOpacity(0.8),
                                      fontFamily: 'Poppins',
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: isSmallScreen ? 30.0 : 40.0),

                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: SizedBox(
                            width: double.infinity,
                            child: Container(
                              alignment: Alignment.center,
                              child: AnimatedButton(
                                text: 'COMMENCER LE QUIZ',
                                onPressed: () {
                                  final randomQuestions = _sessionService.getRandomQuestions(count: 20);

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => QuizScreen(
                                        questions: randomQuestions,
                                        isRandomSession: true,
                                      ),
                                    ),
                                  );
                                },
                                icon: Icons.play_arrow_rounded,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: isSmallScreen ? 20.0 : 30.0),

                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: SizedBox(
                            width: double.infinity,
                            child: isSmallScreen
                                ? Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _buildStatItem(
                                      Icons.check_circle,
                                      '${allQuestions.length}',
                                      'Questions',
                                      isSmallScreen,
                                    ),
                                    _buildStatItem(
                                      Icons.shuffle,
                                      '20',
                                      'Par Session',
                                      isSmallScreen,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16.0),
                                _buildStatItem(
                                  Icons.history,
                                  '${stats['recentlyAsked']}',
                                  'Récentes',
                                  isSmallScreen,
                                ),
                              ],
                            )
                                : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _buildStatItem(
                                  Icons.check_circle,
                                  '${allQuestions.length}',
                                  'Questions',
                                  isSmallScreen,
                                ),
                                _buildStatItem(
                                  Icons.shuffle,
                                  '20',
                                  'Par Session',
                                  isSmallScreen,
                                ),
                                _buildStatItem(
                                  Icons.history,
                                  '${stats['recentlyAsked']}',
                                  'Récentes',
                                  isSmallScreen,
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: isSmallScreen ? 16.0 : 20.0),

                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: isSmallScreen ? 8.0 : 0.0,
                            ),
                            child: Text(
                              'Questions uniques : ${stats['recentlyAsked']}/${allQuestions.length} posées',
                              style: TextStyle(
                                fontSize: isSmallScreen ? 12.0 : 14.0,
                                color: Colors.white.withOpacity(0.6),
                                fontFamily: 'Poppins',
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),

                        // Espace pour le bas de l'écran (SANS LE CRÉDIT)
                        SizedBox(height: isSmallScreen ? 40.0 : 60.0),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label, bool isSmallScreen) {
    return Column(
      children: [
        Icon(
          icon,
          color: Colors.white.withOpacity(0.8),
          size: isSmallScreen ? 24.0 : 30.0,
        ),
        SizedBox(height: isSmallScreen ? 6.0 : 8.0),
        Text(
          value,
          style: TextStyle(
            fontSize: isSmallScreen ? 16.0 : 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: isSmallScreen ? 10.0 : 12.0,
            color: Colors.white.withOpacity(0.6),
          ),
        ),
      ],
    );
  }
}