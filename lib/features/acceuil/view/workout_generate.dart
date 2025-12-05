// lib/widgets/workout_generator.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './provider.dart';
import './error_dialog.dart';
import './workout_view.dart';

class WorkoutGenerator extends StatelessWidget {
  final int minutes;
  final String label;
  final IconData icon;
  final Color color;

  const WorkoutGenerator({
    this.minutes = 20,
    this.label = 'Entraînement Express',
    this.icon = Icons.flash_on,
    this.color = Colors.orange,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => _generateWorkout(context),
      icon: Icon(icon),
      label: Text('$label ($minutes min)'),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _generateWorkout(BuildContext context) async {
    final provider = Provider.of<UserProvider>(context, listen: false);

    // Vérifier si l'utilisateur a complété le questionnaire
    if (provider.userData == null) {
      ErrorDialog.show(
        context: context,
        title: 'Profil incomplet',
        message:
            'Veuillez d\'abord compléter votre profil pour générer un entraînement personnalisé.',
        buttonText: 'OK',
      );
      return;
    }

    try {
      final workout = await provider.generateQuickWorkout(minutes);

      if (workout['error'] != null) {
        ErrorDialog.show(
          context: context,
          title: 'Erreur',
          message:
              'Impossible de générer l\'entraînement. '
              'Veuillez réessayer plus tard.',
          onRetry: () => _generateWorkout(context),
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WorkoutDetailScreen(workout: workout),
          ),
        );
      }
    } catch (e) {
      ErrorDialog.showNetworkError(
        context,
        onRetry: () => _generateWorkout(context),
      );
    }
  }
}
