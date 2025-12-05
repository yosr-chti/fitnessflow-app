// lib/widgets/error_dialog.dart
import 'package:flutter/material.dart';

class ErrorDialog {
  static void show({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
    VoidCallback? onRetry,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.error_outline, color: Colors.orange),
            SizedBox(width: 8),
            Text(title),
          ],
        ),
        content: Text(message),
        actions: [
          if (onRetry != null)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                onRetry();
              },
              child: Text(buttonText ?? 'Réessayer'),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  static void showNetworkError(BuildContext context, {VoidCallback? onRetry}) {
    show(
      context: context,
      title: 'Problème de connexion',
      message: 'Impossible de se connecter au serveur. '
          'Vérifiez votre connexion internet et réessayez.',
      buttonText: 'Réessayer',
      onRetry: onRetry,
    );
  }

  static void showApiError(BuildContext context, {VoidCallback? onRetry}) {
    show(
      context: context,
      title: 'Erreur de service',
      message: 'Le service de recommandations est temporairement indisponible. '
          'Veuillez réessayer plus tard.',
      buttonText: 'Réessayer',
      onRetry: onRetry,
    );
  }
}