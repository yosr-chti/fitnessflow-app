// lib/providers/user_provider.dart - VERSION CORRIGÉE
import 'dart:convert';
import 'package:flutter/material.dart';
import '../model/model.dart';  // ✅ Correction du chemin
import './service.dart';  // ✅ Correction du chemin
import './servicegestion.dart';  // ✅ Correction du chemin

class UserProvider with ChangeNotifier {
  UserData? _userData;
  List<Recommendation> _recommendations = [];
  bool _isLoading = false;
  String? _error;
  bool _hasInternetError = false;

  UserData? get userData => _userData;
  List<Recommendation> get recommendations => _recommendations;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasInternetError => _hasInternetError;

  Future<void> loadUserData() async {
    _isLoading = true;
    _error = null;
    _hasInternetError = false;
    notifyListeners();
    
    try {
      final data = await DataService().getUserData();
      if (data != null) {
        _userData = data;
        await _generateRecommendations();
      }
    } catch (e) {
      _error = 'Impossible de charger vos données: $e';
      print('Error loading user data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveUserData(UserData data) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      await DataService().saveUserData(data);
      _userData = data;
      await _generateRecommendations();
    } catch (e) {
      _error = 'Failed to save user data: $e';
      print('Error saving user data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _generateRecommendations() async {
    if (_userData == null) return;
    
    print('Starting recommendation generation for user: ${_userData!.goals}');
    
    try {
      final geminiService = GeminiService();
      
      // Vérifier d'abord si Gemini est initialisé
      try {
        await geminiService.initialize();
      } catch (e) {
        print('Gemini initialization failed: $e');
        _hasInternetError = true;
        _showDefaultRecommendations();
        return;
      }
      
      // Générer le plan d'entraînement
      print('Generating workout plan...');
      final workoutPlan = await geminiService.getCachedOrGenerate(
        'workout_${_userData!.hashCode}',
        () => _generateWorkoutPlan(geminiService),
      );
      
      print('Workout plan response: ${workoutPlan.substring(0, min(200, workoutPlan.length))}...');
      
      // Vérifier si c'est du JSON valide
      Map<String, dynamic> workoutJson;
      try {
        workoutJson = jsonDecode(workoutPlan);
      } catch (e) {
        print('Invalid JSON in workout plan: $e');
        print('Raw response: $workoutPlan');
        workoutJson = {'error': 'Invalid JSON response', 'raw': workoutPlan.substring(0, 100)};
      }
      
      if (workoutJson['error'] == null) {
        _recommendations.add(Recommendation(
          type: 'workout',
          title: 'Plan d\'entraînement personnalisé',
          description: 'Adapté à vos objectifs et niveau',
          details: workoutJson,
        ));
        print('Workout plan added successfully');
      } else {
        print('Workout plan error: ${workoutJson['error']}');
      }

      // Générer plan alimentaire
      print('Generating meal plan...');
      final mealPlan = await geminiService.getCachedOrGenerate(
        'meal_${_userData!.hashCode}',
        () => _generateMealPlan(geminiService),
      );
      
      print('Meal plan response: ${mealPlan.substring(0, min(200, mealPlan.length))}...');
      
      // Vérifier si c'est du JSON valide
      Map<String, dynamic> mealJson;
      try {
        mealJson = jsonDecode(mealPlan);
      } catch (e) {
        print('Invalid JSON in meal plan: $e');
        print('Raw response: $mealPlan');
        mealJson = {'error': 'Invalid JSON response', 'raw': mealPlan.substring(0, 100)};
      }
      
      if (mealJson['error'] == null) {
        _recommendations.add(Recommendation(
          type: 'meal',
          title: 'Plan alimentaire équilibré',
          description: 'Nutrition adaptée à vos besoins',
          details: mealJson,
        ));
        print('Meal plan added successfully');
      } else {
        print('Meal plan error: ${mealJson['error']}');
      }

      await DataService().saveRecommendations(_recommendations);
      print('Recommendations saved: ${_recommendations.length}');
      
    } catch (e) {
      print('Error generating recommendations: $e');
      print('Stack trace: ${e.toString()}');
      _hasInternetError = true;
      _showDefaultRecommendations();
    }
  }

  Future<String> _generateWorkoutPlan(GeminiService service) async {
    try {
      print('Calling generateWorkoutPlan with user data: ${_userData!.toJson()}');
      final result = await service.generateWorkoutPlan(_userData!);
      print('Workout plan generated, length: ${result.length}');
      return result;
    } catch (e) {
      print('Workout plan generation error: $e');
      // Retourner un plan par défaut
      return jsonEncode({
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
                "calories": 50
              },
              {
                "name": "Squats",
                "sets": 3,
                "reps": "12-15",
                "description": "Gardez le dos droit, descendez comme pour vous asseoir",
                "calories": 60
              },
              {
                "name": "Gainage",
                "sets": 3,
                "reps": "30 secondes",
                "description": "En appui sur les avant-bras, contractez les abdos",
                "calories": 40
              }
            ],
            "total_duration": 30,
            "total_calories": 150,
            "tips": ["Commencez doucement", "Buvez de l'eau", "Respectez les temps de repos"]
          }
        ],
        "generated_at": DateTime.now().toIso8601String(),
        "note": "Plan par défaut généré localement"
      });
    }
  }

  Future<String> _generateMealPlan(GeminiService service) async {
    try {
      print('Calling generateMealPlan with user data');
      final result = await service.generateMealPlan(_userData!);
      print('Meal plan generated, length: ${result.length}');
      return result;
    } catch (e) {
      print('Meal plan generation error: $e');
      // Retourner un plan par défaut
      return jsonEncode({
        "daily_meals": {
          "breakfast": {
            "name": "Omelette aux légumes",
            "ingredients": ["2 œufs", "Légumes variés (poivrons, oignons, champignons)", "1 tranche de pain complet"],
            "quantities": ["2 unités", "100g", "1 tranche"],
            "nutrition": {
              "calories": 350,
              "protein": 25,
              "carbs": 20,
              "fat": 18
            },
            "prep_time": 15,
            "recipe": "1. Battez les œufs\n2. Faites revenir les légumes\n3. Ajoutez les œufs et faites cuire"
          },
          "lunch": {
            "name": "Poulet grillé avec légumes",
            "ingredients": ["150g poulet", "Riz brun", "Brocoli", "Carottes"],
            "quantities": ["150g", "100g cuit", "100g", "50g"],
            "nutrition": {
              "calories": 500,
              "protein": 35,
              "carbs": 45,
              "fat": 15
            },
            "prep_time": 25,
            "recipe": "1. Faites griller le poulet\n2. Faites cuire le riz\n3. Cuisez les légumes à la vapeur"
          },
          "dinner": {
            "name": "Salade de saumon",
            "ingredients": ["100g saumon", "Salade verte", "Avocat", "Tomates cerises"],
            "quantities": ["100g", "50g", "½ avocat", "100g"],
            "nutrition": {
              "calories": 400,
              "protein": 30,
              "carbs": 15,
              "fat": 25
            },
            "prep_time": 10,
            "recipe": "1. Faites griller le saumon\n2. Mélangez tous les ingrédients\n3. Assaisonnez légèrement"
          },
          "snacks": [
            {
              "name": "Yaourt grec avec fruits",
              "ingredients": ["Yaourt grec", "Fruits rouges", "Noix"],
              "quantities": ["150g", "50g", "10g"],
              "nutrition": {
                "calories": 200,
                "protein": 15,
                "carbs": 20,
                "fat": 8
              }
            }
          ]
        },
        "total_daily_nutrition": {
          "calories": 1450,
          "protein": 105,
          "carbs": 100,
          "fat": 66
        },
        "tips": [
          "Buvez au moins 2L d'eau par jour",
          "Mangez toutes les 3-4 heures",
          "Évitez les boissons sucrées"
        ],
        "generated_at": DateTime.now().toIso8601String(),
        "note": "Plan par défaut généré localement"
      });
    }
  }

  void _showDefaultRecommendations() {
    print('Showing default recommendations');
    
    // Ajouter des recommandations par défaut
    _recommendations.add(Recommendation(
      type: 'workout',
      title: 'Entraînement de base',
      description: 'Commencez avec ces exercices fondamentaux',
      details: {
        'exercises': [
          {'name': 'Marche rapide', 'duration': '30 min', 'freq': '3x/semaine', 'calories': 150},
          {'name': 'Pompes', 'sets': 3, 'reps': '10-12', 'rest': '60s', 'calories': 50},
          {'name': 'Squats', 'sets': 3, 'reps': '15-20', 'rest': '60s', 'calories': 60},
          {'name': 'Gainage', 'sets': 3, 'duration': '30s', 'rest': '30s', 'calories': 40},
        ],
        'weekly_schedule': {
          'Lundi': 'Full Body',
          'Mercredi': 'Cardio + Abdos',
          'Vendredi': 'Full Body',
        },
        'tips': [
          'Commencez par 10-15 minutes par session',
          'Augmentez progressivement l\'intensité',
          'Écoutez votre corps et reposez-vous si nécessaire'
        ]
      },
    ));
    
    _recommendations.add(Recommendation(
      type: 'meal',
      title: 'Nutrition équilibrée',
      description: 'Recommandations alimentaires de base',
      details: {
        'tips': [
          'Buvez 2L d\'eau par jour',
          'Mangez des protéines à chaque repas',
          'Privilégiez les fruits et légumes',
          'Limitez les aliments transformés',
          'Mangez des graisses saines (avocat, noix, huile d\'olive)'
        ],
        'sample_day': {
          'Petit-déjeuner': 'Œufs + pain complet + fruit',
          'Déjeuner': 'Protéine + légumes + féculents complets',
          'Dîner': 'Protéine légère + légumes verts',
          'Collations': 'Fruit, yaourt, noix'
        }
      },
    ));
    
    notifyListeners();
  }

  // Méthode pour rafraîchir les recommandations
  Future<void> refreshRecommendations({bool force = false}) async {
    if (_userData == null) {
      _error = 'Aucune donnée utilisateur';
      return;
    }
    
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final geminiService = GeminiService();
      
      if (force) {
        geminiService.clearCache();
      }
      
      // Régénérer les recommandations
      _recommendations.clear();
      await _generateRecommendations();
      
    } catch (e) {
      _error = 'Impossible de rafraîchir les recommandations: $e';
      print('Error refreshing recommendations: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String> getDailyMotivation() async {
    if (_userData == null) return 'Commence ton parcours fitness aujourd\'hui! 💪';
    
    try {
      final geminiService = GeminiService();
      await geminiService.initialize();
      return await geminiService.getDailyMotivation(_userData!);
    } catch (e) {
      print('Error getting daily motivation: $e');
      // Messages de motivation par défaut
      final defaultMotivations = [
        'Chaque petit pas compte. Continue! 🚀',
        'La discipline aujourd\'hui créera la liberté demain. 💪',
        'Ton corps peut tout supporter. C\'est ton mental qu\'il faut convaincre. 🧠',
        'Ne rêve pas de résultats, travaille pour les obtenir. ⭐',
        'Le succès n\'est pas final, l\'échec n\'est pas fatal. Continue! 🌟'
      ];
      return defaultMotivations[DateTime.now().day % defaultMotivations.length];
    }
  }

  Future<Map<String, dynamic>> generateQuickWorkout(int minutes) async {
    if (_userData == null) return {'error': 'User data not found'};
    
    try {
      final geminiService = GeminiService();
      await geminiService.initialize();
      final workout = await geminiService.generateQuickWorkout(_userData!, minutes);
      
      try {
        return jsonDecode(workout);
      } catch (e) {
        print('Invalid JSON in quick workout: $e');
        print('Raw: $workout');
        // Retourner un workout par défaut
        return {
          'workout_name': 'Entraînement Express $minutes min',
          'duration': minutes,
          'exercises': [
            {
              'name': 'Jumping Jacks',
              'duration_seconds': 40,
              'rest_seconds': 20,
              'description': 'Sautez en écartant les jambes et en levant les bras'
            },
            {
              'name': 'Pompes (sur les genoux si nécessaire)',
              'duration_seconds': 40,
              'rest_seconds': 20,
              'description': 'Gardez le dos droit et les abdos contractés'
            },
            {
              'name': 'Squats',
              'duration_seconds': 40,
              'rest_seconds': 20,
              'description': 'Descendez comme pour vous asseoir, gardez le dos droit'
            },
            {
              'name': 'Gainage',
              'duration_seconds': 30,
              'rest_seconds': 30,
              'description': 'En appui sur les avant-bras, contractez les abdos'
            }
          ],
          'estimated_calories': minutes * 8,
          'circuits': 3,
          'total_exercises': 4,
          'note': 'Workout généré localement'
        };
      }
    } catch (e) {
      print('Error generating quick workout: $e');
      return {'error': 'Failed to generate workout: $e'};
    }
  }

  void clearError() {
    _error = null;
    _hasInternetError = false;
    notifyListeners();
  }
}

// Helper function pour min
int min(int a, int b) => a < b ? a : b;