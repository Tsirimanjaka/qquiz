import 'dart:math';
import '../models/quiz_question.dart';
import '../utils/quiz_data.dart';

class QuizSessionService {
  // Singleton pattern
  static final QuizSessionService _instance = QuizSessionService._internal();
  factory QuizSessionService() => _instance;
  QuizSessionService._internal();

  // Suivi des questions posées par session
  Map<int, DateTime> _questionHistory = {};
  final int _historyLimit = 50; // Garder l'historique des 50 dernières questions

  // Algorithmes de sélection
  List<QuizQuestion> getRandomQuestions({int count = 20}) {
    if (count > allQuestions.length) {
      count = allQuestions.length;
    }

    // 1. Filtrer les questions récemment posées
    final now = DateTime.now();
    final recentQuestions = _questionHistory.entries
        .where((entry) => now.difference(entry.value).inHours < 24)
        .map((e) => e.key)
        .toSet();

    // 2. Prioriser les questions moins fréquentes
    final List<QuizQuestion> availableQuestions = allQuestions
        .where((q) => !recentQuestions.contains(q.id))
        .toList();

    // 3. Si pas assez de questions "fraîches", compléter avec d'autres
    List<QuizQuestion> selectedQuestions = [];

    if (availableQuestions.length >= count) {
      // Suffisamment de questions non récentes
      selectedQuestions = _selectWithWeightedRandom(availableQuestions, count);
    } else {
      // Prendre d'abord les questions non récentes
      selectedQuestions.addAll(availableQuestions);

      // Compléter avec d'autres questions (en évitant les trop récentes)
      final remainingCount = count - selectedQuestions.length;
      final otherQuestions = allQuestions
          .where((q) => !selectedQuestions.contains(q))
          .toList();

      if (otherQuestions.isNotEmpty) {
        final additional = _selectWithWeightedRandom(
            otherQuestions,
            remainingCount
        );
        selectedQuestions.addAll(additional);
      }
    }

    // 4. Mélanger pour éviter l'ordre catégoriel
    selectedQuestions.shuffle();

    // 5. Mettre à jour l'historique
    _updateHistory(selectedQuestions);

    return selectedQuestions;
  }

  // Algorithme de sélection pondérée (moins fréquent = plus de chance)
  List<QuizQuestion> _selectWithWeightedRandom(
      List<QuizQuestion> questions,
      int count
      ) {
    if (questions.length <= count) {
      return List.from(questions)..shuffle();
    }

    // Calculer les poids basés sur la fréquence dans l'historique
    final weights = questions.map((q) {
      final frequency = _questionHistory[q.id] != null ? 1.0 : 0.0;
      return 1.0 / (1.0 + frequency); // Plus rare = poids plus élevé
    }).toList();

    // Sélection aléatoire pondérée
    final selected = <QuizQuestion>[];
    final random = Random();

    while (selected.length < count && questions.isNotEmpty) {
      // Calculer la somme totale des poids
      final totalWeight = weights.reduce((a, b) => a + b);

      // Choisir un seuil aléatoire
      double threshold = random.nextDouble() * totalWeight;

      // Trouver la question correspondante
      for (int i = 0; i < questions.length; i++) {
        threshold -= weights[i];
        if (threshold <= 0) {
          selected.add(questions[i]);

          // Retirer la question sélectionnée pour éviter les doublons
          questions.removeAt(i);
          weights.removeAt(i);
          break;
        }
      }
    }

    return selected;
  }

  // Mettre à jour l'historique
  void _updateHistory(List<QuizQuestion> selectedQuestions) {
    final now = DateTime.now();

    // Ajouter les nouvelles questions à l'historique
    for (final question in selectedQuestions) {
      _questionHistory[question.id] = now;
    }

    // Nettoyer l'historique si trop long
    if (_questionHistory.length > _historyLimit) {
      final sortedEntries = _questionHistory.entries.toList()
        ..sort((a, b) => a.value.compareTo(b.value));

      final toRemove = sortedEntries.take(
          _questionHistory.length - _historyLimit
      ).map((e) => e.key).toList();

      for (final key in toRemove) {
        _questionHistory.remove(key);
      }
    }
  }

  // Réinitialiser l'historique (pour tests ou nouvelle session complète)
  void resetHistory() {
    _questionHistory.clear();
  }

  // Obtenir des statistiques sur l'historique
  Map<String, dynamic> getSessionStats() {
    final now = DateTime.now();
    final recentQuestions = _questionHistory.entries
        .where((entry) => now.difference(entry.value).inDays < 1)
        .length;

    return {
      'totalQuestions': allQuestions.length,
      'recentlyAsked': recentQuestions,
      'historySize': _questionHistory.length,
    };
  }
}