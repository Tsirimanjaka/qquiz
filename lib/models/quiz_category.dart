import 'dart:ui';

class QuizCategory {
  final String name;
  final String icon;
  final Color color;
  final int questionCount;

  QuizCategory({
    required this.name,
    required this.icon,
    required this.color,
    required this.questionCount,
  });
}