// lib/widgets/profile_step.dart - Version complète modifiée
import 'package:flutter/material.dart';

class ProfileStep extends StatefulWidget {
  final Function({
    String? gender,
    String? level,
    String? availability,
    String? age,
  }) onDataChanged;
  
  final String? initialAge;
  final String? initialGender;
  final String? initialLevel;
  final String? initialAvailability;

  ProfileStep({
    required this.onDataChanged,
    this.initialAge,
    this.initialGender,
    this.initialLevel,
    this.initialAvailability,
  });

  @override
  _ProfileStepState createState() => _ProfileStepState();
}

class _ProfileStepState extends State<ProfileStep> {
  late TextEditingController _ageController;
  String? _selectedGender;
  String? _selectedLevel;
  String? _selectedAvailability;

  @override
  void initState() {
    super.initState();
    _ageController = TextEditingController(text: widget.initialAge ?? '');
    _selectedGender = widget.initialGender;
    _selectedLevel = widget.initialLevel;
    _selectedAvailability = widget.initialAvailability;
  }

  @override
  void dispose() {
    _ageController.dispose();
    super.dispose();
  }

  void _notifyParent() {
    widget.onDataChanged(
      age: _ageController.text,
      gender: _selectedGender,
      level: _selectedLevel,
      availability: _selectedAvailability,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ton Profil Sportif',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Ces informations nous aideront à adapter ton programme',
            style: TextStyle(
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 32),
          
          // Age input
          Text(
            'Âge',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          TextField(
            controller: _ageController,
            decoration: InputDecoration(
              hintText: 'Entrez votre âge',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) => _notifyParent(),
          ),
          SizedBox(height: 24),
          
          // Gender selection
          Text(
            'Genre',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _GenderChip(
                label: 'Homme',
                selected: _selectedGender == 'Homme',
                onSelected: (selected) {
                  setState(() {
                    _selectedGender = selected ? 'Homme' : null;
                  });
                  _notifyParent();
                },
              ),
              _GenderChip(
                label: 'Femme',
                selected: _selectedGender == 'Femme',
                onSelected: (selected) {
                  setState(() {
                    _selectedGender = selected ? 'Femme' : null;
                  });
                  _notifyParent();
                },
              ),
              _GenderChip(
                label: 'Autre',
                selected: _selectedGender == 'Autre',
                onSelected: (selected) {
                  setState(() {
                    _selectedGender = selected ? 'Autre' : null;
                  });
                  _notifyParent();
                },
              ),
              _GenderChip(
                label: 'Ne pas préciser',
                selected: _selectedGender == 'Ne pas préciser',
                onSelected: (selected) {
                  setState(() {
                    _selectedGender = selected ? 'Ne pas préciser' : null;
                  });
                  _notifyParent();
                },
              ),
            ],
          ),
          SizedBox(height: 24),
          
          // Level selection
          Text(
            'Niveau actuel',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _LevelChip(
                label: 'Débutant complet',
                subtitle: 'Jamais fait de sport',
                selected: _selectedLevel == 'Débutant complet',
                onSelected: (selected) {
                  setState(() {
                    _selectedLevel = selected ? 'Débutant complet' : null;
                  });
                  _notifyParent();
                },
              ),
              _LevelChip(
                label: 'Débutant actif',
                subtitle: 'Quelques expériences',
                selected: _selectedLevel == 'Débutant actif',
                onSelected: (selected) {
                  setState(() {
                    _selectedLevel = selected ? 'Débutant actif' : null;
                  });
                  _notifyParent();
                },
              ),
              _LevelChip(
                label: 'Intermédiaire',
                subtitle: '1-3 ans de pratique',
                selected: _selectedLevel == 'Intermédiaire',
                onSelected: (selected) {
                  setState(() {
                    _selectedLevel = selected ? 'Intermédiaire' : null;
                  });
                  _notifyParent();
                },
              ),
              _LevelChip(
                label: 'Avancé',
                subtitle: 'Plus de 3 ans réguliers',
                selected: _selectedLevel == 'Avancé',
                onSelected: (selected) {
                  setState(() {
                    _selectedLevel = selected ? 'Avancé' : null;
                  });
                  _notifyParent();
                },
              ),
              _LevelChip(
                label: 'Athlète',
                subtitle: 'Pratique intensive',
                selected: _selectedLevel == 'Athlète',
                onSelected: (selected) {
                  setState(() {
                    _selectedLevel = selected ? 'Athlète' : null;
                  });
                  _notifyParent();
                },
              ),
            ],
          ),
          SizedBox(height: 24),
          
          // Availability
          Text(
            'Disponibilité par semaine',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _AvailabilityChip(
                days: '1-2 jours',
                selected: _selectedAvailability == '1-2 jours',
                onSelected: (selected) {
                  setState(() {
                    _selectedAvailability = selected ? '1-2 jours' : null;
                  });
                  _notifyParent();
                },
              ),
              _AvailabilityChip(
                days: '3-4 jours',
                selected: _selectedAvailability == '3-4 jours',
                onSelected: (selected) {
                  setState(() {
                    _selectedAvailability = selected ? '3-4 jours' : null;
                  });
                  _notifyParent();
                },
              ),
              _AvailabilityChip(
                days: '5-6 jours',
                selected: _selectedAvailability == '5-6 jours',
                onSelected: (selected) {
                  setState(() {
                    _selectedAvailability = selected ? '5-6 jours' : null;
                  });
                  _notifyParent();
                },
              ),
              _AvailabilityChip(
                days: 'Tous les jours',
                selected: _selectedAvailability == 'Tous les jours',
                onSelected: (selected) {
                  setState(() {
                    _selectedAvailability = selected ? 'Tous les jours' : null;
                  });
                  _notifyParent();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GenderChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  _GenderChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black,
      ),
      selectedColor: Colors.blue,
    );
  }
}

class _LevelChip extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool selected;
  final ValueChanged<bool> onSelected;

  _LevelChip({
    required this.label,
    required this.subtitle,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      child: Card(
        color: selected ? Colors.blue[50] : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: selected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
        ),
        child: InkWell(
          onTap: () => onSelected(!selected),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                    color: selected ? Colors.blue : Colors.black,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: selected ? Colors.blue[700] : Colors.grey[600],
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

class _AvailabilityChip extends StatelessWidget {
  final String days;
  final bool selected;
  final ValueChanged<bool> onSelected;

  _AvailabilityChip({
    required this.days,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(days),
      selected: selected,
      onSelected: onSelected,
      labelStyle: TextStyle(
        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
      ),
      selectedColor: Colors.blue[100],
      checkmarkColor: Colors.blue,
    );
  }
}