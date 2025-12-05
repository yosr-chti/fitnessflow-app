// lib/screens/loading_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './provider.dart';

class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    _generateRecommendations();
  }

  Future<void> _generateRecommendations() async {
    final provider = Provider.of<UserProvider>(context, listen: false);
    await provider.loadUserData();
    
    if (provider.error == null) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
            SizedBox(height: 20),
            Text(
              'Création de ton programme personnalisé...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 10),
            Text(
              'L\'IA analyse tes préférences et crée\nles meilleures recommandations pour toi',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
            SizedBox(height: 30),
            Consumer<UserProvider>(
              builder: (context, provider, child) {
                if (provider.error != null) {
                  return Column(
                    children: [
                      Text(
                        'Erreur: ${provider.error}',
                        style: TextStyle(color: Colors.red),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () => _generateRecommendations(),
                        child: Text('Réessayer'),
                      ),
                    ],
                  );
                }
                return SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}