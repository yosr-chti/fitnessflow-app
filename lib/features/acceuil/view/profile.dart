// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profil'),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              _showSettings(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile header
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue[50],
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blue[100],
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Jean Dupont',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Membre depuis 3 mois',
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _ProfileStat(
                        value: '12',
                        label: 'Séances',
                      ),
                      SizedBox(width: 24),
                      _ProfileStat(
                        value: '73.5',
                        label: 'Poids (kg)',
                      ),
                      SizedBox(width: 24),
                      _ProfileStat(
                        value: '95%',
                        label: 'Assiduité',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Profile options
            ListView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                _ProfileOption(
                  icon: Icons.edit,
                  title: 'Modifier le profil',
                  onTap: () {},
                ),
                _ProfileOption(
                  icon: Icons.fitness_center,
                  title: 'Mes objectifs',
                  subtitle: 'Perdre du poids, Tonification',
                  onTap: () {},
                ),
                _ProfileOption(
                  icon: Icons.restaurant,
                  title: 'Préférences alimentaires',
                  subtitle: 'Sans gluten, Riche en protéines',
                  onTap: () {},
                ),
                _ProfileOption(
                  icon: Icons.accessibility_new,
                  title: 'Capacités physiques',
                  subtitle: 'Débutant, Pas de blessures',
                  onTap: () {},
                ),
                _ProfileOption(
                  icon: Icons.notifications,
                  title: 'Notifications',
                  onTap: () {},
                ),
                _ProfileOption(
                  icon: Icons.privacy_tip,
                  title: 'Confidentialité',
                  onTap: () {},
                ),
                _ProfileOption(
                  icon: Icons.help_outline,
                  title: 'Aide & Support',
                  onTap: () {},
                ),
                _ProfileOption(
                  icon: Icons.logout,
                  title: 'Déconnexion',
                  color: Colors.red,
                  onTap: () {},
                ),
              ],
            ),
            
            SizedBox(height: 32),
            
            // App info
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    'FitnessFlow v1.0.0',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '© 2024 FitnessFlow. Tous droits réservés.',
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.dark_mode),
                title: Text('Mode sombre'),
                trailing: Switch(value: false, onChanged: (value) {}),
              ),
              ListTile(
                leading: Icon(Icons.language),
                title: Text('Langue'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
              ListTile(
                leading: Icon(Icons.storage),
                title: Text('Gestion des données'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
              ListTile(
                leading: Icon(Icons.delete),
                title: Text('Supprimer les données'),
                titleTextStyle: TextStyle(color: Colors.red),
                onTap: () {},
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String value;
  final String label;

  _ProfileStat({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}

class _ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? color;
  final VoidCallback onTap;

  _ProfileOption({
    required this.icon,
    required this.title,
    this.subtitle,
    this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: (color ?? Colors.blue).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: color ?? Colors.blue,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}