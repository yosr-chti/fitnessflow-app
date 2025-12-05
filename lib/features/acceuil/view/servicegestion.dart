// lib/services/data_service.dart - Version améliorée
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/model.dart';

class DataService {
  static final DataService _instance = DataService._internal();
  factory DataService() => _instance;
  DataService._internal();

  static const String _userDataKey = 'user_data';
  static const String _recommendationsKey = 'recommendations';
  static const String _progressKey = 'progress';
  static const String _settingsKey = 'settings';

  Future<void> saveUserData(UserData userData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = jsonEncode(userData.toJson());
      await prefs.setString(_userDataKey, jsonString);
      print('User data saved successfully');
    } catch (e) {
      print('Error saving user data: $e');
      rethrow;
    }
  }

  Future<UserData?> getUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_userDataKey);

      if (jsonString != null && jsonString.isNotEmpty) {
        final json = jsonDecode(jsonString) as Map<String, dynamic>;
        return UserData.fromJson(json);
      }
      return null;
    } catch (e) {
      print('Error parsing user data: $e');
      // En cas d'erreur, supprimer les données corrompues
      await _clearCorruptedData(_userDataKey);
      return null;
    }
  }

  Future<void> saveRecommendations(List<Recommendation> recommendations) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = recommendations.map((r) => {
        'type': r.type,
        'title': r.title,
        'description': r.description,
        'details': r.details,
        'schedule': r.schedule?.toIso8601String(),
      }).toList();

      await prefs.setString(_recommendationsKey, jsonEncode(jsonList));
      print('${recommendations.length} recommendations saved');
    } catch (e) {
      print('Error saving recommendations: $e');
      rethrow;
    }
  }

  Future<List<Recommendation>> getRecommendations() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_recommendationsKey);

      if (jsonString != null && jsonString.isNotEmpty) {
        final jsonList = jsonDecode(jsonString) as List;
        return jsonList.map((json) {
          try {
            return Recommendation(
              type: json['type'] ?? 'unknown',
              title: json['title'] ?? 'No title',
              description: json['description'] ?? '',
              details: json['details'] is Map 
                  ? Map<String, dynamic>.from(json['details']) 
                  : <String, dynamic>{},
              schedule: json['schedule'] != null 
                  ? DateTime.tryParse(json['schedule']) 
                  : null,
            );
          } catch (e) {
            print('Error parsing individual recommendation: $e');
            return Recommendation(
              type: 'error',
              title: 'Corrupted data',
              description: 'Unable to load this recommendation',
              details: {},
            );
          }
        }).toList();
      }
      return [];
    } catch (e) {
      print('Error loading recommendations: $e');
      await _clearCorruptedData(_recommendationsKey);
      return [];
    }
  }

  Future<void> saveProgressData(Map<String, dynamic> progress) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existingData = await getProgressData();
      existingData.addAll(progress);
      
      // Filtrer les valeurs null
      final cleanData = existingData..removeWhere((key, value) => value == null);
      
      await prefs.setString(_progressKey, jsonEncode(cleanData));
    } catch (e) {
      print('Error saving progress data: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getProgressData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_progressKey);

      if (jsonString != null && jsonString.isNotEmpty) {
        final Map<String, dynamic> data = Map<String, dynamic>.from(jsonDecode(jsonString));
        return data;
      }
      return {};
    } catch (e) {
      print('Error loading progress data: $e');
      await _clearCorruptedData(_progressKey);
      return {};
    }
  }

  // Méthode pour sauvegarder des paramètres
  Future<void> saveSetting(String key, dynamic value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final settings = await getSettings();
      settings[key] = value;
      await prefs.setString(_settingsKey, jsonEncode(settings));
    } catch (e) {
      print('Error saving setting $key: $e');
    }
  }

  Future<Map<String, dynamic>> getSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_settingsKey);
      
      if (jsonString != null && jsonString.isNotEmpty) {
        return Map<String, dynamic>.from(jsonDecode(jsonString));
      }
      return {};
    } catch (e) {
      print('Error loading settings: $e');
      return {};
    }
  }

  // Méthode pour effacer une clé spécifique
  Future<void> clearKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  // Nettoyer les données corrompues
  Future<void> _clearCorruptedData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
    print('Cleared corrupted data for key: $key');
  }

  Future<void> clearAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      print('All data cleared successfully');
    } catch (e) {
      print('Error clearing all data: $e');
      rethrow;
    }
  }

  // Vérifier si des données utilisateur existent
  Future<bool> hasUserData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_userDataKey);
  }

  // Obtenir la taille des données stockées (pour debug)
  Future<int> getDataSize() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();
    int totalSize = 0;
    
    for (final key in keys) {
      final value = prefs.getString(key);
      if (value != null) {
        totalSize += value.length;
      }
    }
    
    return totalSize;
  }
}