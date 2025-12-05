// lib/widgets/health_step.dart
import 'package:flutter/material.dart';

class HealthStep extends StatefulWidget {
  // AJOUTEZ TOUS CES PARAMÈTRES
  final Function(Map<String, dynamic>) onDataChanged;
  final String? initialNutritionGoal;
  final List<String>? initialRestrictions;
  final String? initialAllergies;
  final String? initialConditions;

  const HealthStep({
    Key? key,
    required this.onDataChanged,             // AJOUTEZ
    this.initialNutritionGoal,               // AJOUTEZ
    this.initialRestrictions,                // AJOUTEZ
    this.initialAllergies,                   // AJOUTEZ
    this.initialConditions,                  // AJOUTEZ
  }) : super(key: key);

  @override
  _HealthStepState createState() => _HealthStepState();
}

class _HealthStepState extends State<HealthStep> {
  String? _selectedNutritionGoal;
  final List<String> _selectedRestrictions = [];
  final TextEditingController _allergiesController = TextEditingController();
  final TextEditingController _conditionsController = TextEditingController();

  final List<String> nutritionGoals = [
    'Perte de poids',
    'Prise de masse',
    'Manger plus sain',
    'Suivi des calories',
    'Recettes équilibrées',
    'Pas de suivi alimentaire'
  ];

  final List<String> dietaryRestrictions = [
    'Végétarien',
    'Vegan',
    'Sans gluten',
    'Sans lactose',
    'Hypocalorique',
    'Riches en protéines',
    'Aucune restriction'
  ];

  @override
  void initState() {
    super.initState();
    
    // INITIALISEZ AVEC LES VALEURS PASSÉES
    _selectedNutritionGoal = widget.initialNutritionGoal;
    
    if (widget.initialRestrictions != null) {
      _selectedRestrictions.addAll(widget.initialRestrictions!);
    }
    
    if (widget.initialAllergies != null && widget.initialAllergies!.isNotEmpty) {
      _allergiesController.text = widget.initialAllergies!;
    }
    
    if (widget.initialConditions != null && widget.initialConditions!.isNotEmpty) {
      _conditionsController.text = widget.initialConditions!;
    }
    
    // Appelez le callback au début pour initialiser les données
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateData();
    });
  }

  void _updateData() {
    // CRÉEZ LES DONNÉES À ENVOYER
    final healthData = {
      'nutritionGoal': _selectedNutritionGoal,
      'restrictions': List<String>.from(_selectedRestrictions),
      'allergies': _allergiesController.text,
      'conditions': _conditionsController.text,
    };
    
    // APPELEZ LE CALLBACK
    widget.onDataChanged(healthData);
  }

  void _onNutritionGoalChanged(String? goal) {
    setState(() {
      _selectedNutritionGoal = goal;
      _updateData();
    });
  }

  void _onRestrictionToggled(String restriction) {
    setState(() {
      if (_selectedRestrictions.contains(restriction)) {
        _selectedRestrictions.remove(restriction);
      } else {
        if (restriction == 'Aucune restriction') {
          _selectedRestrictions.clear();
          _selectedRestrictions.add(restriction);
        } else {
          _selectedRestrictions.remove('Aucune restriction');
          _selectedRestrictions.add(restriction);
        }
      }
      _updateData();
    });
  }

  void _onAllergiesChanged(String value) {
    _updateData();
  }

  void _onConditionsChanged(String value) {
    _updateData();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nutrition & Santé',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Informations importantes pour ta sécurité et ton bien-être',
            style: TextStyle(
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 32),
          
          // Nutrition Goals
          Text(
            'Objectif nutrition',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: nutritionGoals.map((goal) {
              return ChoiceChip(
                label: Text(goal),
                selected: _selectedNutritionGoal == goal,
                onSelected: (selected) {
                  _onNutritionGoalChanged(selected ? goal : null);
                },
              );
            }).toList(),
          ),
          
          SizedBox(height: 32),
          
          // Dietary Restrictions
          Text(
            'Régimes/Restrictions alimentaires',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Plusieurs réponses possibles',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: dietaryRestrictions.map((restriction) {
              final isSelected = _selectedRestrictions.contains(restriction);
              return FilterChip(
                label: Text(restriction),
                selected: isSelected,
                onSelected: (_) => _onRestrictionToggled(restriction),
                selectedColor: Colors.green[100],
                checkmarkColor: Colors.green,
              );
            }).toList(),
          ),
          
          SizedBox(height: 32),
          
          // Allergies
          Text(
            'Allergies alimentaires',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          TextField(
            controller: _allergiesController,
            decoration: InputDecoration(
              hintText: 'Ex: Arachides, fruits de mer, lactose...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            maxLines: 2,
            onChanged: _onAllergiesChanged,
          ),
          
          SizedBox(height: 24),
          
          // Health Conditions
          Text(
            'Conditions de santé importantes',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Ex: Diabète, hypertension, problèmes articulaires...',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          SizedBox(height: 8),
          TextField(
            controller: _conditionsController,
            decoration: InputDecoration(
              hintText: 'Aucune',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            maxLines: 3,
            onChanged: _onConditionsChanged,
          ),
          
          SizedBox(height: 32),
          
          // Medical Advice
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color.fromARGB(255, 235, 206, 161)),
            ),
            child: Row(
              children: [
                Icon(Icons.warning_amber, color: Colors.orange),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Consulte un professionnel de santé avant de commencer un nouveau programme d\'exercice.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange[800],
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

  @override
  void dispose() {
    _allergiesController.dispose();
    _conditionsController.dispose();
    super.dispose();
  }
}