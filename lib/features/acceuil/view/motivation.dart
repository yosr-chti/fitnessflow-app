// lib/widgets/motivations_step.dart - VERSION MODIFIÉE
import 'package:flutter/material.dart';

class MotivationsStep extends StatefulWidget {
  final Function({
    String? motivation,
    String? challenge,
    List<String>? features,
  }) onDataChanged;
  
  final String? initialMotivation;
  final String? initialChallenge;
  final List<String> initialFeatures;

  MotivationsStep({
    required this.onDataChanged,
    this.initialMotivation,
    this.initialChallenge,
    this.initialFeatures = const [],
  });

  @override
  _MotivationsStepState createState() => _MotivationsStepState();
}

class _MotivationsStepState extends State<MotivationsStep> {
  String? _selectedMotivation;
  String? _selectedChallenge;
  final List<String> _selectedFeatures = [];

  final List<Map<String, dynamic>> motivations = [
    {
      'title': 'Résultats visibles',
      'icon': Icons.trending_up,
      'color': Colors.green,
      'description': 'Voir mon corps changer',
    },
    {
      'title': 'Sentiment de bien-être',
      'icon': Icons.emoji_emotions,
      'color': Colors.blue,
      'description': 'Me sentir mieux dans mon corps',
    },
    {
      'title': 'Défis personnels',
      'icon': Icons.flag,
      'color': Colors.orange,
      'description': 'Repousser mes limites',
    },
    {
      'title': 'Communauté',
      'icon': Icons.people,
      'color': Colors.purple,
      'description': 'Partager avec d\'autres',
    },
    {
      'title': 'Routine et discipline',
      'icon': Icons.schedule,
      'color': Colors.indigo,
      'description': 'Créer de bonnes habitudes',
    },
    {
      'title': 'Plaisir de l\'activité',
      'icon': Icons.sports,
      'color': Colors.red,
      'description': 'Prendre du plaisir à bouger',
    },
  ];

  final List<Map<String, dynamic>> challenges = [
    {
      'title': 'Manque de temps',
      'icon': Icons.timer_off,
      'color': Colors.grey,
    },
    {
      'title': 'Manque de motivation',
      'icon': Icons.mood_bad,
      'color': Colors.grey,
    },
    {
      'title': 'Ne sais pas par où commencer',
      'icon': Icons.help,
      'color': Colors.grey,
    },
    {
      'title': 'Blessures/douleurs',
      'icon': Icons.healing,
      'color': Colors.grey,
    },
    {
      'title': 'Nutrition difficile',
      'icon': Icons.restaurant,
      'color': Colors.grey,
    },
    {
      'title': 'Pas de lieu adapté',
      'icon': Icons.home,
      'color': Colors.grey,
    },
  ];

  final List<Map<String, dynamic>> features = [
    {
      'title': 'Programme vidéo guidé',
      'icon': Icons.videocam,
      'color': Colors.blue,
    },
    {
      'title': 'Suivi de progression',
      'icon': Icons.photo_camera,
      'color': Colors.green,
    },
    {
      'title': 'Communauté/challenges',
      'icon': Icons.people,
      'color': Colors.orange,
    },
    {
      'title': 'Coach virtuel IA',
      'icon': Icons.smart_toy,
      'color': Colors.purple,
    },
    {
      'title': 'Rappel d\'hydratation',
      'icon': Icons.water_drop,
      'color': Colors.cyan,
    },
    {
      'title': 'Planificateur de repas',
      'icon': Icons.restaurant_menu,
      'color': Colors.red,
    },
    {
      'title': 'Méditations/respiration',
      'icon': Icons.self_improvement,
      'color': Colors.teal,
    },
    {
      'title': 'Conseil en temps réel',
      'icon': Icons.feedback,
      'color': Colors.amber,
    },
    {
      'title': 'Synchronisation montre',
      'icon': Icons.watch,
      'color': Colors.indigo,
    },
    {
      'title': 'Suggestions adaptatives',
      'icon': Icons.auto_awesome,
      'color': Colors.pink,
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedMotivation = widget.initialMotivation;
    _selectedChallenge = widget.initialChallenge;
    _selectedFeatures.addAll(widget.initialFeatures);
  }

  void _notifyParent() {
    widget.onDataChanged(
      motivation: _selectedMotivation,
      challenge: _selectedChallenge,
      features: _selectedFeatures,
    );
  }

  void _onMotivationSelected(String motivation) {
    setState(() {
      _selectedMotivation = motivation;
    });
    _notifyParent();
  }

  void _onChallengeSelected(String challenge) {
    setState(() {
      _selectedChallenge = challenge;
    });
    _notifyParent();
  }

  void _onFeatureSelected(String feature) {
    setState(() {
      if (_selectedFeatures.contains(feature)) {
        _selectedFeatures.remove(feature);
      } else if (_selectedFeatures.length < 3) {
        _selectedFeatures.add(feature);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Maximum 3 fonctionnalités sélectionnées'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    });
    _notifyParent();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Motivations & Fonctionnalités',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Dernière étape ! Aide-nous à comprendre ce qui te motive',
            style: TextStyle(
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 32),
          
          // Motivations
          Text(
            'Qu\'est-ce qui te motive le plus ?',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 12),
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: motivations.length,
              itemBuilder: (context, index) {
                final motivation = motivations[index];
                return _MotivationCard(
                  title: motivation['title'],
                  icon: motivation['icon'],
                  color: motivation['color'],
                  description: motivation['description'],
                  selected: _selectedMotivation == motivation['title'],
                  onTap: () => _onMotivationSelected(motivation['title']),
                );
              },
            ),
          ),
          
          SizedBox(height: 32),
          
          // Challenges
          Text(
            'Ton plus grand défi actuel',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 3,
            ),
            itemCount: challenges.length,
            itemBuilder: (context, index) {
              final challenge = challenges[index];
              return _ChallengeCard(
                title: challenge['title'],
                icon: challenge['icon'],
                selected: _selectedChallenge == challenge['title'],
                onTap: () => _onChallengeSelected(challenge['title']),
              );
            },
          ),
          
          SizedBox(height: 32),
          
          // Dream Features
          Text(
            'Dans ton appli sport idéale, tu aimerais :',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Choisis les 3 plus importantes',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
            ),
            itemCount: features.length,
            itemBuilder: (context, index) {
              final feature = features[index];
              final isSelected = _selectedFeatures.contains(feature['title']);
              return _FeatureCard(
                title: feature['title'],
                icon: feature['icon'],
                color: feature['color'],
                isSelected: isSelected,
                onTap: () => _onFeatureSelected(feature['title']),
              );
            },
          ),
          
          SizedBox(height: 32),
          
          // Additional comments
          Text(
            'Autres besoins ou commentaires ?',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: 'Ex: J\'aimerais pouvoir suivre mes séances avec des amis...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            maxLines: 3,
            onChanged: (value) {
              // Optionnel: vous pouvez aussi envoyer les commentaires
              _notifyParent();
            },
          ),
          
          SizedBox(height: 32),
          
          // Completion message
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color.fromARGB(255, 105, 126, 106)),
            ),
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Félicitations !',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green[800],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Ton programme personnalisé sera prêt dès que tu cliqueras sur "Terminer"',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.green[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Debug: Afficher les sélections (à retirer en production)
          if (_selectedMotivation != null || _selectedChallenge != null || _selectedFeatures.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sélections actuelles:',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 4),
                    if (_selectedMotivation != null)
                      Text('Motivation: $_selectedMotivation', style: TextStyle(fontSize: 11)),
                    if (_selectedChallenge != null)
                      Text('Défi: $_selectedChallenge', style: TextStyle(fontSize: 11)),
                    if (_selectedFeatures.isNotEmpty)
                      Text('Fonctionnalités: ${_selectedFeatures.length}/3', style: TextStyle(fontSize: 11)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MotivationCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  _MotivationCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          color: selected ? color.withOpacity(0.1) : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: selected ? color : Colors.transparent,
              width: 2,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color.withOpacity(selected ? 0.2 : 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color),
                ),
                SizedBox(height: 8),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: selected ? color : Colors.black,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  _ChallengeCard({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: selected ? Colors.orange[50] : Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? Colors.orange : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(icon, size: 16, color: Colors.grey[600]),
            ),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: selected ? Colors.orange[800] : Colors.grey[700],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  _FeatureCard({
    required this.title,
    required this.icon,
    required this.color,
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
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 20, color: color),
                  SizedBox(height: 8),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? color : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            
            // Selection indicator
            if (isSelected)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    size: 10,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}