// lib/screens/workout_screen.dart
import 'package:flutter/material.dart';

class WorkoutScreen extends StatefulWidget {
  @override
  _WorkoutScreenState createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  String _selectedCategory = 'Tous';

  final List<String> categories = [
    'Tous',
    'Sans matériel',
    'Musculation',
    'Cardio',
    'Yoga',
    'HIIT',
    'Étirement',
  ];

  final List<Map<String, dynamic>> workouts = [
    {
      'title': 'HIIT Brûle Graisse',
      'category': 'HIIT',
      'duration': '20 min',
      'level': 'Débutant',
      'calories': 250,
      'icon': Icons.local_fire_department,
      'color': Colors.orange,
    },
    {
      'title': 'Full Body Strength',
      'category': 'Musculation',
      'duration': '45 min',
      'level': 'Intermédiaire',
      'calories': 350,
      'icon': Icons.fitness_center,
      'color': Colors.blue,
    },
    {
      'title': 'Yoga Matinal',
      'category': 'Yoga',
      'duration': '30 min',
      'level': 'Tous niveaux',
      'calories': 150,
      'icon': Icons.self_improvement,
      'color': Colors.green,
    },
    {
      'title': 'Cardio Intensif',
      'category': 'Cardio',
      'duration': '25 min',
      'level': 'Avancé',
      'calories': 300,
      'icon': Icons.directions_run,
      'color': Colors.red,
    },
    {
      'title': 'Abdos Express',
      'category': 'Sans matériel',
      'duration': '15 min',
      'level': 'Débutant',
      'calories': 120,
      'icon': Icons.accessibility_new,
      'color': Colors.purple,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredWorkouts = _selectedCategory == 'Tous'
        ? workouts
        : workouts.where((w) => w['category'] == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Entraînements'),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Categories filter
          Container(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: _selectedCategory == category,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = selected ? category : 'Tous';
                      });
                    },
                  ),
                );
              },
            ),
          ),
          
          // Workouts grid
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: filteredWorkouts.length,
              itemBuilder: (context, index) {
                final workout = filteredWorkouts[index];
                return _WorkoutCard(
                  title: workout['title'],
                  category: workout['category'],
                  duration: workout['duration'],
                  level: workout['level'],
                  calories: workout['calories'],
                  icon: workout['icon'],
                  color: workout['color'],
                  onTap: () {
                    // Navigate to workout detail
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Start quick workout
        },
        child: Icon(Icons.play_arrow),
        backgroundColor: Colors.blue,
      ),
    );
  }
}

class _WorkoutCard extends StatelessWidget {
  final String title;
  final String category;
  final String duration;
  final String level;
  final int calories;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  _WorkoutCard({
    required this.title,
    required this.category,
    required this.duration,
    required this.level,
    required this.calories,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              
              SizedBox(width: 16),
              
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '$category • $level',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Chip(
                          label: Text(duration),
                          backgroundColor: Colors.grey[100],
                          labelStyle: TextStyle(fontSize: 12),
                        ),
                        SizedBox(width: 8),
                        Chip(
                          label: Text('$calories kcal'),
                          backgroundColor: Colors.grey[100],
                          labelStyle: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Action
              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}