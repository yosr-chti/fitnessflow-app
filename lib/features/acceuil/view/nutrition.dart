// lib/screens/nutrition_screen.dart
import 'package:flutter/material.dart';

class NutritionScreen extends StatefulWidget {
  @override
  _NutritionScreenState createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  double _caloriesConsumed = 1250;
  double _caloriesGoal = 1800;

  final List<Map<String, dynamic>> meals = [
    {
      'type': 'Petit-déjeuner',
      'time': '08:00',
      'calories': 350,
      'items': ['Omelette (2 œufs)', 'Pain complet', 'Banane'],
      'icon': Icons.breakfast_dining,
      'color': Colors.orange,
    },
    {
      'type': 'Déjeuner',
      'time': '13:00',
      'calories': 650,
      'items': ['Poulet grillé (150g)', 'Riz brun', 'Brocoli vapeur'],
      'icon': Icons.lunch_dining,
      'color': Colors.blue,
    },
    {
      'type': 'Collation',
      'time': '16:00',
      'calories': 150,
      'items': ['Yaourt grec', 'Amandes (30g)'],
      'icon': Icons.cookie,
      'color': Colors.purple,
    },
    {
      'type': 'Dîner',
      'time': '20:00',
      'calories': 250,
      'items': ['Salade César', 'Saumon (100g)'],
      'icon': Icons.dinner_dining,
      'color': Colors.green,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final percentage = _caloriesConsumed / _caloriesGoal;

    return Scaffold(
      appBar: AppBar(
        title: Text('Nutrition'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              _showAddMealDialog();
            },
          ),
          IconButton(
            icon: Icon(Icons.insights),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Calories progress
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue[50],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Aujourd\'hui',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '${_caloriesConsumed.toInt()} / ${_caloriesGoal.toInt()} kcal',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Text(
                          '${(percentage * 100).toInt()}%',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                LinearProgressIndicator(
                  value: percentage,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    percentage >= 1 ? Colors.red : Colors.blue,
                  ),
                  minHeight: 12,
                  borderRadius: BorderRadius.circular(6),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Protéines: 85g',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    Text(
                      'Glucides: 120g',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    Text(
                      'Lipides: 45g',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Meals list
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                return _MealCard(
                  type: meal['type'],
                  time: meal['time'],
                  calories: meal['calories'],
                  items: meal['items'],
                  icon: meal['icon'],
                  color: meal['color'],
                  onAdd: () {
                    _showAddFoodDialog(meal['type']);
                  },
                );
              },
            ),
          ),
          
          // Quick add
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: const Color.fromARGB(255, 142, 111, 111))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Besoin d\'idées de repas ?'),
                TextButton(
                  onPressed: () {
                    // Navigate to recipes
                  },
                  child: Text('Voir recettes'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddMealDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Ajouter un repas'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.breakfast_dining),
                title: Text('Petit-déjeuner'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.lunch_dining),
                title: Text('Déjeuner'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.dinner_dining),
                title: Text('Dîner'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.cookie),
                title: Text('Collation'),
                onTap: () {},
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Annuler'),
            ),
          ],
        );
      },
    );
  }

  void _showAddFoodDialog(String mealType) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Ajouter un aliment à $mealType'),
          content: TextField(
            decoration: InputDecoration(
              hintText: 'Rechercher un aliment...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Annuler'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Ajouter'),
            ),
          ],
        );
      },
    );
  }
}

class _MealCard extends StatelessWidget {
  final String type;
  final String time;
  final int calories;
  final List<String> items;
  final IconData icon;
  final Color color;
  final VoidCallback onAdd;

  _MealCard({
    required this.type,
    required this.time,
    required this.calories,
    required this.items,
    required this.icon,
    required this.color,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(icon, color: color, size: 20),
                    ),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          type,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          time,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$calories kcal',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12),
            
            // Food items
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: items.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: Row(
                    children: [
                      Icon(Icons.circle, size: 6, color: Colors.grey),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            
            SizedBox(height: 12),
            
            // Add button
            OutlinedButton.icon(
              onPressed: onAdd,
              icon: Icon(Icons.add, size: 16),
              label: Text('Ajouter un aliment'),
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 40),
              ),
            ),
          ],
        ),
      ),
    );
  }
}