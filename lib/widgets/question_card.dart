import 'package:flutter/material.dart';

import '../models/quiz_question.dart';

class QuestionCard extends StatefulWidget {
  final QuizQuestion question;
  final bool isAnswered;
  final int? selectedAnswer;
  final Function(int) onAnswerSelected;

  const QuestionCard({
    super.key,
    required this.question,
    required this.isAnswered,
    required this.selectedAnswer,
    required this.onAnswerSelected,
  });

  @override
  State<QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<QuestionCard> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isVerySmallScreen = screenWidth < 400;

    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 16.0 : 24.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(isSmallScreen ? 16.0 : 20.0),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Numéro de question
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 10.0 : 12.0,
                  vertical: isSmallScreen ? 4.0 : 6.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.blueAccent),
                ),
                child: Text(
                  'Question',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isSmallScreen ? 12.0 : 14.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: isSmallScreen ? 12.0 : 20.0),

          // Texte de la question
          Text(
            widget.question.question,
            style: TextStyle(
              fontSize: isSmallScreen
                  ? isVerySmallScreen ? 18.0 : 20.0
                  : 22.0,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontFamily: 'Poppins',
              height: 1.4,
            ),
          ),

          SizedBox(height: isSmallScreen ? 16.0 : 30.0),

          // Options de réponse
          Column(
            children: widget.question.options.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              final isSelected = widget.selectedAnswer == index;
              final isCorrect = index == widget.question.correctAnswerIndex;
              final letter = String.fromCharCode(65 + index); // A, B, C, D

              return GestureDetector(
                onTap: () => widget.onAnswerSelected(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: EdgeInsets.only(bottom: isSmallScreen ? 12.0 : 16.0),
                  padding: EdgeInsets.all(isSmallScreen ? 14.0 : 18.0),
                  decoration: BoxDecoration(
                    color: _getOptionColor(isSelected, isCorrect),
                    borderRadius: BorderRadius.circular(isSmallScreen ? 12.0 : 16.0),
                    border: Border.all(
                      color: _getBorderColor(isSelected, isCorrect),
                      width: 2,
                    ),
                    boxShadow: isSelected && !widget.isAnswered
                        ? [
                      BoxShadow(
                        color: Colors.blueAccent.withOpacity(0.4),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ]
                        : null,
                  ),
                  child: Row(
                    children: [
                      // Lettre de l'option
                      Container(
                        width: isSmallScreen ? 32.0 : 40.0,
                        height: isSmallScreen ? 32.0 : 40.0,
                        decoration: BoxDecoration(
                          color: _getLetterBackgroundColor(isSelected, isCorrect),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _getLetterBorderColor(isSelected, isCorrect),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            letter,
                            style: TextStyle(
                              color: _getLetterTextColor(isSelected, isCorrect),
                              fontSize: isSmallScreen ? 14.0 : 18.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: isSmallScreen ? 12.0 : 16.0),

                      // Texte de l'option
                      Expanded(
                        child: Text(
                          option,
                          style: TextStyle(
                            fontSize: isSmallScreen ? 14.0 : 16.0,
                            color: _getOptionTextColor(isSelected, isCorrect),
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),

                      // Icône d'état
                      if (widget.isAnswered && isCorrect)
                        Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: isSmallScreen ? 20.0 : 24.0,
                        ),
                      if (widget.isAnswered && isSelected && !isCorrect)
                        Icon(
                          Icons.cancel,
                          color: Colors.red,
                          size: isSmallScreen ? 20.0 : 24.0,
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Color _getOptionColor(bool isSelected, bool isCorrect) {
    if (!widget.isAnswered) {
      return isSelected
          ? Colors.blueAccent.withOpacity(0.2)
          : Colors.white.withOpacity(0.05);
    }

    if (isCorrect) {
      return Colors.green.withOpacity(0.2);
    }

    if (isSelected && !isCorrect) {
      return Colors.red.withOpacity(0.2);
    }

    return Colors.white.withOpacity(0.05);
  }

  Color _getBorderColor(bool isSelected, bool isCorrect) {
    if (!widget.isAnswered) {
      return isSelected
          ? Colors.blueAccent
          : Colors.white.withOpacity(0.2);
    }

    if (isCorrect) {
      return Colors.green;
    }

    if (isSelected && !isCorrect) {
      return Colors.red;
    }

    return Colors.white.withOpacity(0.2);
  }

  Color _getLetterBackgroundColor(bool isSelected, bool isCorrect) {
    if (!widget.isAnswered) {
      return isSelected
          ? Colors.blueAccent
          : Colors.transparent;
    }

    if (isCorrect) {
      return Colors.green;
    }

    if (isSelected && !isCorrect) {
      return Colors.red;
    }

    return Colors.transparent;
  }

  Color _getLetterBorderColor(bool isSelected, bool isCorrect) {
    if (!widget.isAnswered) {
      return isSelected
          ? Colors.blueAccent
          : Colors.white.withOpacity(0.3);
    }

    if (isCorrect) {
      return Colors.green;
    }

    if (isSelected && !isCorrect) {
      return Colors.red;
    }

    return Colors.white.withOpacity(0.3);
  }

  Color _getLetterTextColor(bool isSelected, bool isCorrect) {
    if (!widget.isAnswered) {
      return isSelected
          ? Colors.white
          : Colors.white.withOpacity(0.7);
    }

    if (isCorrect || (isSelected && !isCorrect)) {
      return Colors.white;
    }

    return Colors.white.withOpacity(0.7);
  }

  Color _getOptionTextColor(bool isSelected, bool isCorrect) {
    if (!widget.isAnswered) {
      return isSelected
          ? Colors.blueAccent.shade100
          : Colors.white.withOpacity(0.9);
    }

    if (isCorrect) {
      return Colors.green.shade200;
    }

    if (isSelected && !isCorrect) {
      return Colors.red.shade200;
    }

    return Colors.white.withOpacity(0.7);
  }
}