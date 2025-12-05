// lib/widgets/goals_step.dart
import 'package:flutter/material.dart';

class GoalsStep extends StatefulWidget {
  // AJOUTEZ CES PARAMÈTRES
  final Function(List<String>) onDataChanged;
  final List<String>? initialGoals;

  const GoalsStep({
    Key? key,
    required this.onDataChanged, // AJOUTEZ
    this.initialGoals, // AJOUTEZ
  }) : super(key: key);

  @override
  _GoalsStepState createState() => _GoalsStepState();
}

class _GoalsStepState extends State<GoalsStep> {
  List<String> selectedGoals = [];

  final List<Map<String, dynamic>> goals = [
    {
      'title': 'Perdre du poids',
      'icon': Icons.monitor_weight,
      'color': Colors.red,
      'description': 'Brûler les graisses excédentaires',
    },
    {
      'title': 'Prendre du muscle',
      'icon': Icons.fitness_center,
      'color': Colors.blue,
      'description': 'Développer la masse musculaire',
    },
    {
      'title': 'Améliorer l\'endurance',
      'icon': Icons.directions_run,
      'color': Colors.green,
      'description': 'Augmenter la capacité cardio',
    },
    {
      'title': 'Être plus tonique',
      'icon': Icons.accessibility_new,
      'color': Colors.purple,
      'description': 'Raffermir et sculpter le corps',
    },
    {
      'title': 'Santé générale',
      'icon': Icons.favorite,
      'color': Colors.pink,
      'description': 'Améliorer le bien-être global',
    },
    {
      'title': 'Préparation événement',
      'icon': Icons.emoji_events,
      'color': Colors.amber,
      'description': 'Préparer une compétition',
    },
    {
      'title': 'Réduction du stress',
      'icon': Icons.self_improvement,
      'color': Colors.teal,
      'description': 'Relaxation et méditation',
    },
  ];

  @override
  void initState() {
    super.initState();

    // INITIALISEZ AVEC LES VALEURS PASSÉES
    selectedGoals = widget.initialGoals ?? [];

    // Appelez le callback au début pour initialiser les données
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateData();
    });
  }

  void _updateData() {
    // APPELEZ LE CALLBACK AVEC LES DONNÉES ACTUELLES
    widget.onDataChanged(List<String>.from(selectedGoals));
  }

  void _toggleGoal(String goal) {
    setState(() {
      if (selectedGoals.contains(goal)) {
        selectedGoals.remove(goal);
      } else if (selectedGoals.length < 3) {
        selectedGoals.add(goal);
      } else {
        // Show limit reached message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Maximum 3 objectifs sélectionnés'),
            duration: Duration(seconds: 2),
          ),
        );
        return;
      }

      // APPELEZ LE CALLBACK QUAND LES DONNÉES CHANGENT
      _updateData();
    });
  }

  void _removeGoal(String goal) {
    setState(() {
      selectedGoals.remove(goal);
      _updateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tes Objectifs',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Choisis jusqu\'à 3 objectifs principaux',
            style: TextStyle(color: Colors.grey[600]),
          ),
          SizedBox(height: 24),

          // Goals grid
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
            ),
            itemCount: goals.length,
            itemBuilder: (context, index) {
              final goal = goals[index];
              final isSelected = selectedGoals.contains(goal['title']);
              return _GoalCard(
                title: goal['title'],
                icon: goal['icon'],
                color: goal['color'],
                description: goal['description'],
                isSelected: isSelected,
                onTap: () => _toggleGoal(goal['title']),
              );
            },
          ),

          SizedBox(height: 32),

          // Selected goals
          if (selectedGoals.isNotEmpty) ...[
            Text(
              'Tes choix (${selectedGoals.length}/3)',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            ),
            SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children:
                  selectedGoals.map((goal) {
                    return Chip(
                      label: Text(goal),
                      backgroundColor: Colors.blue[50],
                      deleteIcon: Icon(Icons.close, size: 16),
                      onDeleted: () => _removeGoal(goal),
                    );
                  }).toList(),
            ),
          ],

          SizedBox(height: 32),

          // Additional goal input
          Text(
            'Un objectif spécifique ?',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          ),
          SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: 'Ex: Améliorer mon cardio pour le football',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              suffixIcon: IconButton(
                icon: Icon(Icons.add),
                onPressed: () {
                  // Add custom goal
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _GoalCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 2,
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color.withOpacity(isSelected ? 0.2 : 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color),
                  ),
                  SizedBox(height: 12),
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isSelected ? color : Colors.black,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // Selection indicator
            if (isSelected)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, size: 16, color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
