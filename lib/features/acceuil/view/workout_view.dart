

// lib/screens/workout_detail_screen.dart
import 'package:flutter/material.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final Map<String, dynamic> workout;

  WorkoutDetailScreen({required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(workout['workout_name'] ?? 'Entraînement'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Durée totale',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        Text(
                          '${workout['duration']} minutes',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Calories estimées',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        Text(
                          '${workout['estimated_calories']} kcal',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 24),
            
            // Exercices
            Text(
              'Exercices',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            
            if (workout['exercises'] != null)
              ...(workout['exercises'] as List).map((exercise) {
                return Card(
                  margin: EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue[100],
                      child: Icon(Icons.fitness_center, color: Colors.blue),
                    ),
                    title: Text(
                      exercise['name'] ?? 'Exercice',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (exercise['duration_seconds'] != null)
                          Text('Durée: ${exercise['duration_seconds']} secondes'),
                        if (exercise['rest_seconds'] != null)
                          Text('Repos: ${exercise['rest_seconds']} secondes'),
                        if (exercise['description'] != null)
                          Text(
                            exercise['description'],
                            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            
            SizedBox(height: 24),
            
            // Bouton de démarrage
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Démarrer le timer
                },
                icon: Icon(Icons.play_arrow),
                label: Text('Démarrer l\'entraînement'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}