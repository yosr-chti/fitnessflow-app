// lib/models/user_data.dart
class UserData {
  final String? name;
  final int? age;
  final String? gender;
  final String? fitnessLevel;
  final List<String> goals;
  final List<String> exercisePreferences;
  final Map<String, dynamic> healthInfo;
  final Map<String, dynamic> routinePreferences;
  final List<String> motivations;

  UserData({
    this.name,
    this.age,
    this.gender,
    this.fitnessLevel,
    required this.goals,
    required this.exercisePreferences,
    required this.healthInfo,
    required this.routinePreferences,
    required this.motivations,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'gender': gender,
      'fitness_level': fitnessLevel,
      'goals': goals,
      'exercise_preferences': exercisePreferences,
      'health_info': healthInfo,
      'routine_preferences': routinePreferences,
      'motivations': motivations,
    };
  }

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      name: json['name'],
      age: json['age'],
      gender: json['gender'],
      fitnessLevel: json['fitness_level'],
      goals: List<String>.from(json['goals']),
      exercisePreferences: List<String>.from(json['exercise_preferences']),
      healthInfo: Map<String, dynamic>.from(json['health_info']),
      routinePreferences: Map<String, dynamic>.from(json['routine_preferences']),
      motivations: List<String>.from(json['motivations']),
    );
  }
}

// Modèle pour les recommandations
class Recommendation {
  final String type; // 'workout', 'meal', 'tip'
  final String title;
  final String description;
  final Map<String, dynamic> details;
  final DateTime? schedule;

  Recommendation({
    required this.type,
    required this.title,
    required this.description,
    required this.details,
    this.schedule,
  });
}