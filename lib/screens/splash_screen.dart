import 'dart:math';
import 'package:flutter/material.dart';
import 'package:qquiz/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoRotationAnimation;
  late Animation<double> _titleOpacityAnimation;
  late Animation<double> _subtitleOpacityAnimation;
  late Animation<double> _progressAnimation;
  late Animation<double> _backgroundPulseAnimation;
  late Animation<double> _particleSpreadAnimation;
  late Animation<Offset> _titleSlideAnimation;
  late Animation<Color?> _gradientColorAnimation;

  final List<Color> _gradientColors = [
    const Color(0xFF0A2472), // Bleu marine profond
    const Color(0xFF0E6BA8), // Bleu océan
    const Color(0xFF001D4A), // Bleu nuit
    const Color(0xFF6A00F4), // Violet royal
    const Color(0xFF9D00FF), // Violet éclatant
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    );

    // Animation d'échelle élaborée pour le logo
    _logoScaleAnimation = TweenSequence<double>(
      [
        TweenSequenceItem(
          tween: Tween<double>(begin: 0.0, end: 1.2)
              .chain(CurveTween(curve: Curves.elasticOut)),
          weight: 30,
        ),
        TweenSequenceItem(
          tween: Tween<double>(begin: 1.2, end: 0.95)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 20,
        ),
        TweenSequenceItem(
          tween: Tween<double>(begin: 0.95, end: 1.05)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 20,
        ),
        TweenSequenceItem(
          tween: Tween<double>(begin: 1.05, end: 1.0)
              .chain(CurveTween(curve: Curves.elasticOut)),
          weight: 30,
        ),
      ],
    ).animate(_controller);

    // Rotation douce du logo
    _logoRotationAnimation = Tween<double>(begin: -0.2, end: 0.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Animation de fondu pour le titre
    _titleOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 0.7, curve: Curves.easeInOutCubic),
      ),
    );

    // Animation de fondu pour le sous-titre
    _subtitleOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.8, curve: Curves.easeInOutCubic),
      ),
    );

    // Animation de la barre de progression
    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Animation de pulsation de l'arrière-plan
    _backgroundPulseAnimation = TweenSequence<double>(
      [
        TweenSequenceItem(tween: Tween<double>(begin: 0.8, end: 1.0), weight: 25),
        TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 0.9), weight: 25),
        TweenSequenceItem(tween: Tween<double>(begin: 0.9, end: 1.1), weight: 25),
        TweenSequenceItem(tween: Tween<double>(begin: 1.1, end: 1.0), weight: 25),
      ],
    ).animate(_controller);

    // Animation d'expansion des particules
    _particleSpreadAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
      ),
    );

    // Animation de glissement du titre
    _titleSlideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.5),
      end: const Offset(0.0, 0.0),
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.6, curve: Curves.elasticOut),
      ),
    );

    // Animation de couleur du dégradé
    _gradientColorAnimation = ColorTween(
      begin: _gradientColors[0],
      end: _gradientColors.last,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _controller.forward();

    // Navigation vers l'écran d'accueil après 5 secondes
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
          const HomeScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 1200),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 600;

    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.5 * _backgroundPulseAnimation.value,
                colors: [
                  _gradientColors[0].withOpacity(0.9),
                  _gradientColors[2].withOpacity(0.8),
                  _gradientColors[4].withOpacity(0.7),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
            child: Stack(
              children: [
                // Arrière-plan avec effet de particules
                _buildAnimatedBackground(),

                // Contenu principal
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo avec effets
                        Transform.rotate(
                          angle: _logoRotationAnimation.value,
                          child: Transform.scale(
                            scale: _logoScaleAnimation.value,
                            child: Container(
                              width: isSmallScreen ? 160.0 : 200.0,
                              height: isSmallScreen ? 160.0 : 200.0,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    Colors.white.withOpacity(0.95),
                                    Colors.white.withOpacity(0.3),
                                    Colors.transparent,
                                  ],
                                  stops: const [0.0, 0.7, 1.0],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.4),
                                    blurRadius: 40 * _logoScaleAnimation.value,
                                    spreadRadius: 10 * _logoScaleAnimation.value,
                                  ),
                                  BoxShadow(
                                    color: Colors.blueAccent.withOpacity(0.3),
                                    blurRadius: 60 * _logoScaleAnimation.value,
                                    spreadRadius: 20 * _logoScaleAnimation.value,
                                  ),
                                  BoxShadow(
                                    color: Colors.purpleAccent.withOpacity(0.2),
                                    blurRadius: 80 * _logoScaleAnimation.value,
                                    spreadRadius: 30 * _logoScaleAnimation.value,
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  // Cercle intérieur
                                  Center(
                                    child: Container(
                                      width: isSmallScreen ? 100.0 : 130.0,
                                      height: isSmallScreen ? 100.0 : 130.0,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Colors.blueAccent.shade100
                                                .withOpacity(0.9),
                                            Colors.purpleAccent.shade100
                                                .withOpacity(0.9),
                                          ],
                                        ),
                                        border: Border.all(
                                          color: Colors.white.withOpacity(0.8),
                                          width: 3.0,
                                        ),
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.quiz,
                                          size: isSmallScreen ? 60.0 : 80.0,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Effet de brillance
                                  Positioned(
                                    top: 20,
                                    left: 20,
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white.withOpacity(0.3),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 50),

                        // Titre avec effets
                        SlideTransition(
                          position: _titleSlideAnimation,
                          child: FadeTransition(
                            opacity: _titleOpacityAnimation,
                            child: ShaderMask(
                              shaderCallback: (bounds) {
                                return LinearGradient(
                                  colors: [
                                    Colors.white,
                                    Colors.blueAccent.shade100,
                                    Colors.purpleAccent.shade100,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ).createShader(bounds);
                              },
                              child: Text(
                                'Q QUIZ',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isSmallScreen ? 42.0 : 56.0,
                                  fontWeight: FontWeight.w900,
                                  fontFamily: 'Poppins',
                                  letterSpacing: 3.0,
                                  height: 1.1,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Sous-titre
                        FadeTransition(
                          opacity: _subtitleOpacityAnimation,
                          child: Text(
                            'L\'Excellence du Savoir',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 18.0 : 24.0,
                              color: Colors.white.withOpacity(0.9),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Barre de progression élégante
                        SizedBox(
                          width: isSmallScreen ? 250.0 : 300.0,
                          child: Column(
                            children: [
                              // Barre de progression
                              Container(
                                height: 6.0,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10.0),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  children: [
                                    // Fond
                                    Container(
                                      height: 6.0,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.05),
                                        borderRadius:
                                        BorderRadius.circular(10.0),
                                      ),
                                    ),

                                    // Barre de progression animée
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      width: (isSmallScreen ? 250.0 : 300.0) *
                                          _progressAnimation.value,
                                      height: 6.0,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.blueAccent,
                                            Colors.purpleAccent,
                                            Colors.pinkAccent,
                                          ],
                                          stops: const [0.0, 0.5, 1.0],
                                        ),
                                        borderRadius:
                                        BorderRadius.circular(10.0),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.blueAccent
                                                .withOpacity(0.6),
                                            blurRadius: 15,
                                            spreadRadius: 2,
                                          ),
                                          BoxShadow(
                                            color: Colors.purpleAccent
                                                .withOpacity(0.4),
                                            blurRadius: 20,
                                            spreadRadius: 3,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 15),

                              // Pourcentage et indicateur
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'CHARGEMENT',
                                    style: TextStyle(
                                      fontSize: 12.0,
                                      color: Colors.white.withOpacity(0.7),
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                  Text(
                                    '${(_progressAnimation.value * 100).toInt()}%',
                                    style: TextStyle(
                                      fontSize: 16.0,
                                      color: Colors.white,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 60),
                      ],
                    ),
                  ),
                ),

                // Crédit en bas (design amélioré)
                Positioned(
                  bottom: 30,
                  left: 0,
                  right: 0,
                  child: FadeTransition(
                    opacity: _subtitleOpacityAnimation,
                    child: Column(
                      children: [
                        // Ligne décorative animée
                        Container(
                          width: 200 * _progressAnimation.value,
                          height: 1.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.white.withOpacity(0.8),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),

                        // Nom avec effet de brillance
                        ShaderMask(
                          shaderCallback: (bounds) {
                            return LinearGradient(
                              colors: [
                                Colors.white,
                                Colors.blueAccent.shade100,
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ).createShader(bounds);
                          },
                          child: Text(
                            'Tsirimanjaka',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24.0,
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Poppins',
                              letterSpacing: 3.0,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Titre
                        Text(
                          'Développeur flutter',
                          style: TextStyle(
                            fontSize: 12.0,
                            color: Colors.white.withOpacity(0.8),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            letterSpacing: 2.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return Positioned.fill(
      child: CustomPaint(
        painter: _EnhancedBackgroundPainter(
          time: _controller.value * 2,
          particleSpread: _particleSpreadAnimation.value,
          controllerValue: _controller.value,
        ),
      ),
    );
  }

  Widget _buildSkillIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.blueAccent.withOpacity(0.3),
                Colors.purpleAccent.withOpacity(0.3),
              ],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1.0,
            ),
          ),
          child: Center(
            child: Icon(
              icon,
              color: Colors.white.withOpacity(0.9),
              size: 24,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.0,
            color: Colors.white.withOpacity(0.7),
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _EnhancedBackgroundPainter extends CustomPainter {
  final double time;
  final double particleSpread;
  final double controllerValue;

  _EnhancedBackgroundPainter({
    required this.time,
    required this.particleSpread,
    required this.controllerValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width * 0.8;

    // Effet de rayonnement
    final radiationPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (int i = 0; i < 5; i++) {
      final radius = maxRadius * (0.2 + i * 0.15) * particleSpread;
      final opacity = 0.1 - i * 0.02;
      radiationPaint.color = Colors.white.withOpacity(opacity);

      canvas.drawCircle(center, radius, radiationPaint);
    }

    // Particules avancées
    final particleCount = 50;
    for (int i = 0; i < particleCount; i++) {
      final angle = (i * 2 * pi / particleCount) + time;
      final distance = (size.width * 0.4) *
          particleSpread *
          (0.5 + 0.5 * sin(time * 0.5 + i * 0.1));

      final x = center.dx + distance * cos(angle);
      final y = center.dy + distance * sin(angle * 0.7);

      // Couleur basée sur la position
      Color particleColor;
      if (i % 3 == 0) {
        particleColor = Colors.blueAccent.withOpacity(0.3);
      } else if (i % 3 == 1) {
        particleColor = Colors.purpleAccent.withOpacity(0.3);
      } else {
        particleColor = Colors.white.withOpacity(0.2);
      }

      final radius = 2 + sin(time + i) * 1.5;
      final particlePaint = Paint()
        ..color = particleColor
        ..style = PaintingStyle.fill;

      // Effet de traînée
      final trailLength = 3;
      for (int j = 0; j < trailLength; j++) {
        final trailFactor = 1.0 - j / trailLength;
        final trailX = x - cos(angle) * j * 2;
        final trailY = y - sin(angle) * j * 2;
        final trailOpacity = 0.2 * trailFactor;

        canvas.drawCircle(
          Offset(trailX, trailY),
          radius * trailFactor,
          particlePaint..color = particleColor.withOpacity(trailOpacity),
        );
      }

      // Particule principale
      canvas.drawCircle(
        Offset(x, y),
        radius,
        particlePaint,
      );
    }

    // Effet d'anneau rotatif
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: 2 * pi,
        colors: [
          Colors.blueAccent.withOpacity(0.5),
          Colors.purpleAccent.withOpacity(0.5),
          Colors.pinkAccent.withOpacity(0.5),
          Colors.blueAccent.withOpacity(0.5),
        ],
        stops: const [0.0, 0.3, 0.6, 1.0],
        transform: GradientRotation(time),
      ).createShader(Rect.fromCircle(center: center, radius: maxRadius * 0.3));

    final ringRadius = maxRadius * 0.3 * particleSpread;
    canvas.drawCircle(center, ringRadius, ringPaint);
  }

  @override
  bool shouldRepaint(covariant _EnhancedBackgroundPainter oldDelegate) {
    return time != oldDelegate.time ||
        particleSpread != oldDelegate.particleSpread ||
        controllerValue != oldDelegate.controllerValue;
  }
}