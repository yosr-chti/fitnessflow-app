// lib/widgets/preferences_step.dart
import 'package:flutter/material.dart';

class PreferencesStep extends StatefulWidget {
  // AJOUTEZ CES PARAMÈTRES
  final Function(Map<String, dynamic>) onDataChanged;
  final String? initialType;
  final String? initialLocation;
  final String? initialDuration;
  final String? initialIntensity;

  const PreferencesStep({
    Key? key,
    required this.onDataChanged,     // AJOUTEZ
    this.initialType,                // AJOUTEZ
    this.initialLocation,            // AJOUTEZ
    this.initialDuration,            // AJOUTEZ
    this.initialIntensity,           // AJOUTEZ
  }) : super(key: key);

  @override
  _PreferencesStepState createState() => _PreferencesStepState();
}

class _PreferencesStepState extends State<PreferencesStep> {
  String? _selectedType;
  String? _selectedLocation;
  String? _selectedDuration;
  String? _selectedIntensity;

  final List<String> exerciseTypes = [
    'Poids du corps',
    'Musculation',
    'Cardio',
    'Yoga/Pilates',
    'HIIT',
    'Sports collectifs',
    'Mix de tout',
  ];

  final List<String> locations = [
    'À la maison (pas de matériel)',
    'À la maison (avec matériel)',
    'En salle de sport',
    'En extérieur',
    'Peu importe',
  ];

  final List<String> durations = [
    '15-20 min',
    '30 min',
    '45 min',
    '1 heure',
    'Plus d\'1 heure',
  ];

  final List<Map<String, dynamic>> intensityLevels = [
    {
      'level': 'Débutant',
      'description': 'Doux et progressif',
      'icon': Icons.accessible_forward,
      'color': Colors.green,
    },
    {
      'level': 'Modéré',
      'description': 'Équilibré',
      'icon': Icons.directions_walk,
      'color': Colors.blue,
    },
    {
      'level': 'Intense',
      'description': 'Challengeant',
      'icon': Icons.directions_run,
      'color': Colors.orange,
    },
    {
      'level': 'Très intense',
      'description': 'Pour athlètes',
      'icon': Icons.fitness_center,
      'color': Colors.red,
    },
  ];

  @override
  void initState() {
    super.initState();
    
    // INITIALISEZ AVEC LES VALEURS PASSÉES
    _selectedType = widget.initialType;
    _selectedLocation = widget.initialLocation;
    _selectedDuration = widget.initialDuration;
    _selectedIntensity = widget.initialIntensity;
    
    // Appelez le callback au début pour initialiser les données
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateData();
    });
  }

  void _updateData() {
    final preferencesData = {
      'type': _selectedType,
      'location': _selectedLocation,
      'duration': _selectedDuration,
      'intensity': _selectedIntensity,
    };
    
    widget.onDataChanged(preferencesData);
  }

  void _onTypeSelected(String? type) {
    setState(() {
      _selectedType = type;
      _updateData();
    });
  }

  void _onLocationChanged(String? location) {
    setState(() {
      _selectedLocation = location;
      _updateData();
    });
  }

  void _onDurationSelected(String duration) {
    setState(() {
      _selectedDuration = duration;
      _updateData();
    });
  }

  void _onIntensitySelected(String intensity) {
    setState(() {
      _selectedIntensity = intensity;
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
            'Préférences d\'Entraînement',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Personnalise ton expérience d\'entraînement',
            style: TextStyle(color: Colors.grey[600]),
          ),
          SizedBox(height: 32),

          // Exercise Type
          Text(
            'Type d\'exercices que tu aimes',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: exerciseTypes.map((type) {
              return ChoiceChip(
                label: Text(type),
                selected: _selectedType == type,
                onSelected: (selected) {
                  _onTypeSelected(selected ? type : null);
                },
                labelStyle: TextStyle(
                  color: _selectedType == type ? Colors.white : Colors.black,
                ),
                selectedColor: Colors.blue,
              );
            }).toList(),
          ),

          SizedBox(height: 32),

          // Location
          Text(
            'Lieu d\'entraînement préféré',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          ),
          SizedBox(height: 12),
          Column(
            children: locations.map((location) {
              return RadioListTile<String>(
                title: Text(location),
                value: location,
                groupValue: _selectedLocation,
                onChanged: _onLocationChanged,
                contentPadding: EdgeInsets.zero,
              );
            }).toList(),
          ),

          SizedBox(height: 32),

          // Duration
          Text(
            'Durée idéale par session',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          ),
          SizedBox(height: 12),
          Container(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: durations.length,
              itemBuilder: (context, index) {
                final duration = durations[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: _DurationCard(
                    duration: duration,
                    selected: _selectedDuration == duration,
                    onTap: () => _onDurationSelected(duration),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 32),

          // Intensity preference
          Text(
            'Niveau d\'intensité préféré',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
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
            itemCount: intensityLevels.length,
            itemBuilder: (context, index) {
              final intensity = intensityLevels[index];
              return _IntensityCard(
                level: intensity['level'],
                description: intensity['description'],
                icon: intensity['icon'],
                color: intensity['color'],
                selected: _selectedIntensity == intensity['level'],
                onTap: () => _onIntensitySelected(intensity['level']),
              );
            },
          ),

          SizedBox(height: 32),

          // Summary
          if (_selectedType != null ||
              _selectedLocation != null ||
              _selectedDuration != null ||
              _selectedIntensity != null)
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tes préférences',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.blue[800],
                    ),
                  ),
                  SizedBox(height: 12),
                  if (_selectedType != null)
                    _PreferenceItem(label: 'Type', value: _selectedType!),
                  if (_selectedLocation != null)
                    _PreferenceItem(label: 'Lieu', value: _selectedLocation!),
                  if (_selectedDuration != null)
                    _PreferenceItem(label: 'Durée', value: _selectedDuration!),
                  if (_selectedIntensity != null)
                    _PreferenceItem(
                      label: 'Intensité',
                      value: _selectedIntensity!,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _DurationCard extends StatelessWidget {
  final String duration;
  final bool selected;
  final VoidCallback onTap;

  const _DurationCard({
    required this.duration,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        decoration: BoxDecoration(
          color: selected ? Colors.blue[50] : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            duration,
            style: TextStyle(
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              color: selected ? Colors.blue : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

class _IntensityCard extends StatelessWidget {
  final String level;
  final String description;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _IntensityCard({
    required this.level,
    required this.description,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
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
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color.withOpacity(selected ? 0.2 : 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              SizedBox(height: 8),
              Text(
                level,
                style: TextStyle(
                  fontWeight: selected ? FontWeight.bold : FontWeight.w600,
                  color: selected ? color : Colors.black,
                ),
              ),
              SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(fontSize: 10, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PreferenceItem extends StatelessWidget {
  final String label;
  final String value;

  const _PreferenceItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 80,
            child: Text(
              '$label :',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(value, style: TextStyle(color: Colors.blue[800])),
          ),
        ],
      ),
    );
  }
}