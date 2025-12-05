// lib/screens/home_screen.dart - VERSION COMPLÈTE
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './provider.dart';
import './workout_generate.dart';
import './workout_view.dart';

// lib/screens/workout_detail_screen.dart
 
// Si vous utilisez la version avec loading, importez plutôt :
// import '../widgets/workout_generator_with_loading.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return _buildLoadingScreen();
        }
        
        if (provider.error != null) {
          return _buildErrorScreen(context, provider);
        }
        
        return _buildMainContent(context, provider);
      },
    );
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text(
              'Chargement de votre programme...',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorScreen(BuildContext context, UserProvider provider) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              SizedBox(height: 20),
              Text(
                'Oups !',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                provider.error ?? 'Une erreur est survenue',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600]),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  provider.clearError();
                  provider.loadUserData();
                },
                child: Text('Réessayer'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, UserProvider provider) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bonjour,',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            Text(
              provider.userData?.name ?? 'Sportif(ve)',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Daily plan card
            _buildDailyPlanCard(context, provider),
            
            SizedBox(height: 24),
            
            // Quick actions
            _buildQuickActions(context),
            
            SizedBox(height: 24),
            
            // Quick workout section
            _buildQuickWorkoutSection(context, provider),
            
            SizedBox(height: 24),
            
            // Stats
            _buildStatsSection(provider),
            
            SizedBox(height: 24),
            
            // Recommendations
            if (provider.recommendations.isNotEmpty)
              _buildRecommendationsSection(provider),
            
            SizedBox(height: 32),
            
            // Motivation
            _buildMotivationSection(context, provider),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyPlanCard(BuildContext context, UserProvider provider) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue[50]!, Colors.blue[100]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.calendar_today, color: Colors.blue, size: 20),
              ),
              SizedBox(width: 12),
              Text(
                'Programme du jour',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          
          if (provider.recommendations.isNotEmpty)
            Column(
              children: [
                Text(
                  'Tu as des recommandations personnalisées',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // Naviguer vers les recommandations
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('Voir mes recommandations'),
                ),
              ],
            )
          else
            Column(
              children: [
                Text(
                  'Complète ton profil pour obtenir ton programme personnalisé',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // Naviguer vers le questionnaire
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('Compléter mon profil'),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Actions rapides',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16),
        Row(
          children: [
            _buildActionButton(
              icon: Icons.play_arrow,
              label: 'Démarrer',
              color: Colors.blue,
              onTap: () {
                // Démarrer un entraînement
              },
            ),
            SizedBox(width: 12),
            _buildActionButton(
              icon: Icons.add,
              label: 'Ajouter repas',
              color: Colors.green,
              onTap: () {
                // Ajouter un repas
              },
            ),
            SizedBox(width: 12),
            _buildActionButton(
              icon: Icons.timer,
              label: 'Rappel',
              color: Colors.orange,
              onTap: () {
                // Programmer un rappel
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color),
              ),
              SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickWorkoutSection(BuildContext context, UserProvider provider) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 0),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            'Entraînement Express',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue[800],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Génère un entraînement rapide adapté à ton niveau',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600]),
          ),
          SizedBox(height: 16),
          
          // Utilisez WorkoutGenerator ou WorkoutGeneratorWithLoading
          WorkoutGenerator(
            minutes: 20,
            label: 'Générer un workout',
            icon: Icons.auto_awesome,
            color: Colors.orange,
          ),
          
          SizedBox(height: 12),
          
          // Options de durée rapides
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildDurationChip(10, context, provider),
              SizedBox(width: 8),
              _buildDurationChip(30, context, provider),
              SizedBox(width: 8),
              _buildDurationChip(45, context, provider),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDurationChip(int minutes, BuildContext context, UserProvider provider) {
    return ChoiceChip(
      label: Text('${minutes}min'),
      selected: false,
      onSelected: (selected) async {
        if (selected) {
          try {
            final workout = await provider.generateQuickWorkout(minutes);
            if (workout['error'] == null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => WorkoutDetailScreen(workout: workout),
                ),
              );
            }
          } catch (e) {
            print('Error generating $minutes min workout: $e');
          }
        }
      },
    );
  }

  Widget _buildStatsSection(UserProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tes progrès',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(16),
          ),
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Séances cette semaine', style: TextStyle(fontWeight: FontWeight.w500)),
                  Text('0/5', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                ],
              ),
              SizedBox(height: 8),
              LinearProgressIndicator(
                value: 0/5,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              
              SizedBox(height: 16),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Calories brûlées', style: TextStyle(fontWeight: FontWeight.w500)),
                  Text('0 kcal', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                ],
              ),
              SizedBox(height: 8),
              LinearProgressIndicator(
                value: 0/2000,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendationsSection(UserProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recommandations',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        ...provider.recommendations.take(2).map((recommendation) {
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(
                recommendation.type == 'workout' 
                  ? Icons.fitness_center 
                  : Icons.restaurant,
                color: recommendation.type == 'workout' 
                  ? Colors.blue 
                  : Colors.green,
              ),
              title: Text(recommendation.title),
              subtitle: Text(recommendation.description),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Voir les détails
              },
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildMotivationSection(BuildContext context, UserProvider provider) {
    return FutureBuilder<String>(
      future: provider.getDailyMotivation(),
      builder: (context, snapshot) {
        final motivation = snapshot.hasData 
            ? snapshot.data! 
            : 'Chaque petit pas compte. Continue! 🚀';
        
        return Container(
          decoration: BoxDecoration(
            color: Colors.purple[50],
            borderRadius: BorderRadius.circular(16),
          ),
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.psychology, color: Colors.purple, size: 24),
              SizedBox(height: 12),
              Text(
                motivation,
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}