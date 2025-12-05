// lib/screens/questionnaire_screen.dart
import 'package:flutter/material.dart';
import 'package:frontend/features/acceuil/view/profile_step.dart';
import 'package:provider/provider.dart';
import './goals_step.dart';
import './preference.dart';
import './health.dart';
import './routine.dart';
import './motivation.dart';
import '../model/model.dart';
import './provider.dart';
import 'mai_app.dart';


class QuestionnaireScreen extends StatefulWidget {
  @override
  _QuestionnaireScreenState createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  int _currentStep = 0;
  final PageController _pageController = PageController();

  // Contrôleurs et états pour collecter les données
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _allergiesController = TextEditingController();
  final TextEditingController _conditionsController = TextEditingController();
  
  String? _selectedGender;
  String? _selectedLevel;
  String? _selectedAvailability;
  String? _selectedType;
  String? _selectedLocation;
  String? _selectedDuration;
  String? _selectedIntensity;
  String? _selectedNutritionGoal;
  List<String> _selectedRestrictions = [];
  String? _selectedTime;
  String? _selectedFrequency;
  List<String> _selectedFormats = [];
  String? _selectedMotivation;
  String? _selectedChallenge;
  List<String> _selectedFeatures = [];
  List<String> selectedGoals = [];

  @override
  void dispose() {
    _ageController.dispose();
    _allergiesController.dispose();
    _conditionsController.dispose();
    _pageController.dispose();
    super.dispose();
  }
 

  // Fonction CORRIGÉE pour ProfileStep
void updateProfileData({
    String? gender,
    String? level,
    String? availability,
    String? age,
  }) {
    print('Profile updated: gender=$gender, level=$level, age=$age');
    setState(() {
      if (gender != null) _selectedGender = gender;
      if (level != null) _selectedLevel = level;
      if (availability != null) _selectedAvailability = availability;
      if (age != null) _ageController.text = age;
    });
  }

  // MÉTHODES CORRIGÉES (utilisent Map<String, dynamic>):

  

  void updateGoalsData(List<String> goals) {
    setState(() {
      selectedGoals = goals;
    });
  }

  void updatePreferencesData(Map<String, dynamic> data) {
    setState(() {
      _selectedType = data['type'];
      _selectedLocation = data['location'];
      _selectedDuration = data['duration'];
      _selectedIntensity = data['intensity'];
    });
  }

  void updateHealthData(Map<String, dynamic> data) {
    setState(() {
      _selectedNutritionGoal = data['nutritionGoal'];
      _selectedRestrictions = List<String>.from(data['restrictions'] ?? []);
      _allergiesController.text = data['allergies'] ?? '';
      _conditionsController.text = data['conditions'] ?? '';
    });
  }

  void updateRoutineData(Map<String, dynamic> data) {
    setState(() {
      _selectedTime = data['time'];
      _selectedFrequency = data['frequency'];
      _selectedFormats = List<String>.from(data['formats'] ?? []);
    });
  }

  void updateMotivationsData({
  String? motivation,
  String? challenge,
  List<String>? features,
}) {
  setState(() {
    if (motivation != null) _selectedMotivation = motivation;
    if (challenge != null) _selectedChallenge = challenge;
    if (features != null) _selectedFeatures = features;
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Questionnaire',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            if (_currentStep > 0) {
              _pageController.previousPage(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            } else {
              Navigator.pop(context);
            }
          },
        ),
      ),
      body: Column(
        children: [
          // Progress bar
          Container(
            height: 4,
            child: LinearProgressIndicator(
              value: (_currentStep + 1) / 6,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          ),

          // Step indicator
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Étape ${_currentStep + 1}/6',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Questions
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: NeverScrollableScrollPhysics(),
              children: [
                ProfileStep(
                  onDataChanged: updateProfileData,
                  initialAge: _ageController.text,
                  initialGender: _selectedGender,
                  initialLevel: _selectedLevel,
                  initialAvailability: _selectedAvailability,
                ),
                GoalsStep(
                  onDataChanged: updateGoalsData,
                  initialGoals: selectedGoals,
                ),
                PreferencesStep(
                  onDataChanged: updatePreferencesData, // ← FONCTIONNE MAINTENANT
                  initialType: _selectedType,
                  initialLocation: _selectedLocation,
                  initialDuration: _selectedDuration,
                  initialIntensity: _selectedIntensity,
                ),
                HealthStep(
                  onDataChanged: updateHealthData, // ← FONCTIONNE MAINTENANT
                  initialNutritionGoal: _selectedNutritionGoal,
                  initialRestrictions: _selectedRestrictions,
                  initialAllergies: _allergiesController.text,
                  initialConditions: _conditionsController.text,
                ),
                RoutineStep(
                  onDataChanged: updateRoutineData, // ← FONCTIONNE MAINTENANT
                  initialTime: _selectedTime,
                  initialFrequency: _selectedFrequency,
                  initialFormats: _selectedFormats,
                ),
                MotivationsStep(
                  onDataChanged: updateMotivationsData, // ← FONCTIONNE MAINTENANT
                  initialMotivation: _selectedMotivation,
                  initialChallenge: _selectedChallenge,
                  initialFeatures: _selectedFeatures,
                ),
              ],
              onPageChanged: (index) {
                setState(() {
                  _currentStep = index;
                });
              },
            ),
          ),

          // Navigation buttons
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _pageController.previousPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('Précédent'),
                    ),
                  ),
                if (_currentStep > 0) SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentStep < 5) {
                        _pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _submitQuestionnaire();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[600],
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      _currentStep < 5 ? 'Suivant' : 'Terminer',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _submitQuestionnaire() async {
    // Collecter toutes les données
    final userData = UserData(
      name: null,
      age: int.tryParse(_ageController.text),
      gender: _selectedGender,
      fitnessLevel: _selectedLevel,
      goals: selectedGoals,
      exercisePreferences: [
        if (_selectedType != null) _selectedType!,
        if (_selectedLocation != null) _selectedLocation!,
        if (_selectedDuration != null) _selectedDuration!,
        if (_selectedIntensity != null) _selectedIntensity!,
      ],
      healthInfo: {
        'nutrition_goal': _selectedNutritionGoal,
        'restrictions': _selectedRestrictions,
        'allergies': _allergiesController.text,
        'conditions': _conditionsController.text,
        'calorie_target': 2000,
      },
      routinePreferences: {
        'preferred_time': _selectedTime,
        'reminder_frequency': _selectedFrequency,
        'reminder_formats': _selectedFormats,
        'availability': _selectedAvailability,
        'location': _selectedLocation,
      },
      motivations: [
        if (_selectedMotivation != null) _selectedMotivation!,
        if (_selectedChallenge != null) _selectedChallenge!,
        ..._selectedFeatures,
      ],
    );

    print('User data to save: ${userData.toJson()}');

    // Sauvegarder via le provider
    final provider = Provider.of<UserProvider>(context, listen: false);
    await provider.saveUserData(userData);

    // Naviguer vers l'écran principal
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => MainAppScreen()),
    );
  }
}