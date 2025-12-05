// lib/services/gemini_service.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../model/model.dart';

class GeminiService {
  static final GeminiService _instance = GeminiService._internal();
  factory GeminiService() => _instance;
  GeminiService._internal();

  late GenerativeModel _model;
  bool _isInitialized = false;

  // Service de cache
  static final Map<String, dynamic> _cache = {};
  static final Map<String, DateTime> _cacheTimestamps = {};
  static const Duration _cacheDuration = Duration(hours: 1);

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await dotenv.load();
      final apiKey = dotenv.env['GEMINI_API_KEY'];

      if (apiKey == null || apiKey.isEmpty) {
        throw Exception('GEMINI_API_KEY not found in .env file');
      }

      // Initialiser le modèle
      _model = GenerativeModel(model: 'gemini-pro', apiKey: apiKey);

      _isInitialized = true;
    } catch (e) {
      print('Failed to initialize Gemini: $e');
      rethrow;
    }
  }

  // Méthode avec cache et gestion d'erreurs
  Future<String> generateWorkoutPlanWithCache(UserData userData) async {
    try {
      await initialize();

      // Créer une clé unique pour le cache
      final cacheKey = 'workout_plan_${userData.hashCode}';

      // Vérifier le cache
      if (_isCacheValid(cacheKey)) {
        print('Using cached workout plan');
        return _cache[cacheKey];
      }

      // Générer le prompt
      final prompt = """
      Tu es un coach sportif expert. Crée un programme d'entraînement personnalisé.
      
      Informations utilisateur:
      - Âge: ${userData.age ?? 'Non spécifié'}
      - Niveau: ${userData.fitnessLevel ?? 'Débutant'}
      - Objectifs: ${userData.goals.join(', ')}
      - Préférences: ${userData.exercisePreferences.join(', ')}
      - Disponibilité: ${userData.routinePreferences['availability'] ?? 'Non spécifié'}
      - Santé: ${userData.healthInfo['conditions'] ?? 'Aucune condition'}
      
      Crée un programme d'entraînement hebdomadaire détaillé avec:
      1. Jours d'entraînement
      2. Exercices spécifiques avec séries/répétitions
      3. Durée estimée
      4. Calories approximatives brûlées
      5. Conseils de sécurité
      6. Progression recommandée
      
      Format de réponse: JSON valide.
      """;

      // Appeler l'API
      final response = await _model.generateContent([Content.text(prompt)]);

      if (response.text == null) {
        throw Exception('No response from AI');
      }

      // Valider que c'est du JSON valide
      try {
        jsonDecode(response.text!);
      } catch (e) {
        throw Exception('Invalid JSON response from AI');
      }

      // Mettre en cache
      _cache[cacheKey] = response.text!;
      _cacheTimestamps[cacheKey] = DateTime.now();

      return response.text!;
    } catch (e) {
      print('Error generating workout plan: $e');

      // Retourner un plan par défaut en cas d'erreur
      return _getDefaultWorkoutPlan(userData);
    }
  }

  Future<String> generateWorkoutPlan(UserData userData) async {
    try {
      return await getCachedOrGenerate(
        'workout_${userData.hashCode}',
        () async {
          final result = {
            "weekly_plan": [
              {
                "day": "Lundi",
                "focus": "Full Body",
                "exercises": [
                  {
                    "name": "Pompes",
                    "sets": 3,
                    "reps": "10-12",
                    "description": "Gardez le dos droit",
                    "calories": 50,
                  },
                  {
                    "name": "Squats",
                    "sets": 3,
                    "reps": "12-15",
                    "description": "Descendez comme pour vous asseoir",
                    "calories": 60,
                  },
                  {
                    "name": "Gainage",
                    "sets": 3,
                    "reps": "30 secondes",
                    "description": "Contractez les abdos",
                    "calories": 40,
                  },
                ],
                "total_duration": 30,
                "total_calories": 150,
                "tips": ["Commencez doucement", "Buvez de l'eau"],
              },
            ],
            "generated_at": DateTime.now().toIso8601String(),
            "note": "Généré localement",
          };

          return jsonEncode(result);
        },
      );
    } catch (e) {
      print('generateWorkoutPlan error: $e');
      return jsonEncode({'error': e.toString()});
    }
  }

  // Méthode générique avec cache
  Future<String> getCachedOrGenerate(
    String cacheKey,
    Future<String> Function() generator, {
    bool forceRefresh = false,
  }) async {
    try {
      // Vérifier si on force le rafraîchissement
      if (!forceRefresh && _isCacheValid(cacheKey)) {
        return _cache[cacheKey];
      }

      // Générer le contenu
      final result = await generator();

      // Valider que c'est du JSON valide (pour les réponses structurées)
      try {
        jsonDecode(result);
      } catch (e) {
        // Ce n'est pas du JSON, on continue quand même
        print('Response is not JSON, caching anyway');
      }

      // Mettre en cache
      _cache[cacheKey] = result;
      _cacheTimestamps[cacheKey] = DateTime.now();

      return result;
    } catch (e) {
      print('Error in getCachedOrGenerate: $e');

      // Essayer de retourner le cache même s'il est expiré
      if (_cache.containsKey(cacheKey)) {
        print('Returning expired cache due to error');
        return _cache[cacheKey];
      }

      // Sinon, relancer l'erreur
      rethrow;
    }
  }

  Future<String> getDailyMotivation(UserData userData) async {
    try {
      return await getCachedOrGenerate('motivation_${userData.hashCode}', () async {
        final goalsText =
            (userData.goals is List)
                ? (userData.goals as List).join(', ')
                : (userData.goals?.toString() ?? 'tes objectifs');

        // If you have a model call (e.g. callModel / generateText), replace the line below
        // with the actual call to Gemini and return its result.
        return 'Chaque petit pas vers $goalsText compte. Continue aujourd\'hui — tu es plus fort·e que tu ne le penses! 💪';
      });
    } catch (e) {
      print('getDailyMotivation error: $e');
      return 'Chaque petit pas compte. Continue! 🚀';
    }
  }

  /// Generate a quick workout for `minutes` (cached). Returns JSON string.
  Future<String> generateQuickWorkout(UserData userData, int minutes) async {
    try {
      return await getCachedOrGenerate(
        'quickworkout_${userData.hashCode}_$minutes',
        () async {
          // If you have a model call, replace this placeholder with that call.
          final exercises = [
            {
              'name': 'Jumping Jacks',
              'duration_seconds': 40,
              'rest_seconds': 20,
              'description':
                  'Sautez en écartant les jambes et en levant les bras',
            },
            {
              'name': 'Pompes (sur les genoux si nécessaire)',
              'duration_seconds': 40,
              'rest_seconds': 20,
              'description': 'Gardez le dos droit et les abdos contractés',
            },
            {
              'name': 'Squats',
              'duration_seconds': 40,
              'rest_seconds': 20,
              'description':
                  'Descendez comme pour vous asseoir, gardez le dos droit',
            },
            {
              'name': 'Gainage',
              'duration_seconds': 30,
              'rest_seconds': 30,
              'description':
                  'En appui sur les avant-bras, contractez les abdos',
            },
          ];

          final result = {
            'workout_name': 'Entraînement Express $minutes min',
            'duration': minutes,
            'exercises': exercises,
            'estimated_calories': minutes * 8,
            'circuits': 3,
            'total_exercises': exercises.length,
            'note':
                'Généré localement (remplacez par un appel modèle si disponible)',
            'generated_at': DateTime.now().toIso8601String(),
          };

          return jsonEncode(result);
        },
      );
    } catch (e) {
      print('generateQuickWorkout error: $e');
      return jsonEncode({'error': e.toString()});
    }
  }

  Future<String> generateMealPlan(UserData userData) async {
    try {
      return await getCachedOrGenerate('meal_${userData.hashCode}', () async {
        final result = {
          "daily_meals": {
            "breakfast": {
              "name": "Omelette aux légumes",
              "ingredients": [
                "2 œufs",
                "Légumes variés",
                "1 tranche de pain complet",
              ],
              "quantities": ["2 unités", "100g", "1 tranche"],
              "nutrition": {
                "calories": 350,
                "protein": 25,
                "carbs": 20,
                "fat": 18,
              },
              "prep_time": 15,
              "recipe":
                  "1. Battez les œufs\n2. Faites revenir les légumes\n3. Ajoutez les œufs et faites cuire",
            },
            "lunch": {
              "name": "Poulet grillé avec légumes",
              "ingredients": ["150g poulet", "Riz brun", "Brocoli"],
              "quantities": ["150g", "100g", "100g"],
              "nutrition": {
                "calories": 500,
                "protein": 35,
                "carbs": 45,
                "fat": 15,
              },
              "prep_time": 25,
            },
            "dinner": {
              "name": "Salade de saumon",
              "ingredients": ["100g saumon", "Salade verte", "Avocat"],
              "quantities": ["100g", "50g", "½ avocat"],
              "nutrition": {
                "calories": 400,
                "protein": 30,
                "carbs": 15,
                "fat": 25,
              },
              "prep_time": 10,
            },
            "snacks": [
              {
                "name": "Yaourt grec avec fruits",
                "nutrition": {"calories": 200, "protein": 15},
              },
            ],
          },
          "total_daily_nutrition": {
            "calories": 1450,
            "protein": 105,
            "carbs": 100,
            "fat": 66,
          },
          "tips": [
            "Buvez au moins 2L d'eau par jour",
            "Mangez toutes les 3-4 heures",
          ],
          "generated_at": DateTime.now().toIso8601String(),
          "note":
              "Généré localement (remplacez par appel modèle si disponible)",
        };

        return jsonEncode(result);
      });
    } catch (e) {
      print('generateMealPlan error: $e');
      return jsonEncode({'error': e.toString()});
    }
  }

  // Vérifier si le cache est valide
  bool _isCacheValid(String key) {
    if (!_cache.containsKey(key)) return false;

    final timestamp = _cacheTimestamps[key];
    if (timestamp == null) return false;

    return DateTime.now().difference(timestamp) < _cacheDuration;
  }

  // Nettoyer le cache expiré
  void cleanExpiredCache() {
    final now = DateTime.now();
    final expiredKeys =
        _cacheTimestamps.entries
            .where((entry) => now.difference(entry.value) > _cacheDuration)
            .map((entry) => entry.key)
            .toList();

    for (final key in expiredKeys) {
      _cache.remove(key);
      _cacheTimestamps.remove(key);
    }
  }

  // Effacer tout le cache
  void clearCache() {
    _cache.clear();
    _cacheTimestamps.clear();
  }

  // Plan par défaut en cas d'erreur
  String _getDefaultWorkoutPlan(UserData userData) {
    return jsonEncode({
      "weekly_plan": [
        {
          "day": "Lundi",
          "focus": "Full Body",
          "exercises": [
            {
              "name": "Pompes",
              "sets": 3,
              "reps": "10-15",
              "description": "Gardez le dos droit et les abdos contractés",
              "calories": 50,
            },
            {
              "name": "Squats",
              "sets": 3,
              "reps": "12-15",
              "description":
                  "Gardez le dos droit, descendez comme pour vous asseoir",
              "calories": 60,
            },
            {
              "name": "Gainage",
              "sets": 3,
              "reps": "30 secondes",
              "description":
                  "En appui sur les avant-bras, contractez les abdos",
              "calories": 40,
            },
          ],
          "total_duration": 30,
          "total_calories": 150,
          "tips": [
            "Buvez de l'eau régulièrement",
            "Respectez les temps de repos",
            "Écoutez votre corps",
          ],
        },
      ],
      "note":
          "Plan par défaut - Connectez-vous à internet pour un plan personnalisé",
    });
  }
}
