// lib/widgets/routine_step.dart
import 'package:flutter/material.dart';

class RoutineStep extends StatefulWidget {
  // AJOUTEZ CES PARAMÈTRES
  final Function(Map<String, dynamic>) onDataChanged;
  final String? initialTime;
  final String? initialFrequency;
  final List<String>? initialFormats;

  const RoutineStep({
    Key? key,
    required this.onDataChanged,      // AJOUTEZ
    this.initialTime,                 // AJOUTEZ
    this.initialFrequency,            // AJOUTEZ
    this.initialFormats,              // AJOUTEZ
  }) : super(key: key);

  @override
  _RoutineStepState createState() => _RoutineStepState();
}

class _RoutineStepState extends State<RoutineStep> {
  String? _selectedTime;
  String? _selectedFrequency;
  final List<String> _selectedFormats = [];

  final List<String> preferredTimes = [
    'Tôt le matin (6h-8h)',
    'Matinée (9h-12h)',
    'Pause déjeuner (12h-14h)',
    'Après-midi (14h-18h)',
    'Soirée (18h-21h)',
    'Flexible'
  ];

  final List<String> reminderFrequencies = [
    'Notification quotidienne',
    'Rappel avant chaque session',
    'Journalier le matin',
    'Pas de notification'
  ];

  final List<Map<String, dynamic>> reminderFormats = [
    {
      'type': 'Push notification',
      'icon': Icons.notifications,
      'color': Colors.blue,
    },
    {
      'type': 'Email matinal',
      'icon': Icons.email,
      'color': Colors.red,
    },
    {
      'type': 'SMS',
      'icon': Icons.sms,
      'color': Colors.green,
    },
    {
      'type': 'Dans l\'appli seulement',
      'icon': Icons.apps,
      'color': Colors.purple,
    },
  ];

  @override
  void initState() {
    super.initState();
    
    // INITIALISEZ AVEC LES VALEURS PASSÉES
    _selectedTime = widget.initialTime;
    _selectedFrequency = widget.initialFrequency;
    
    if (widget.initialFormats != null) {
      _selectedFormats.addAll(widget.initialFormats!);
    }
    
    // Appelez le callback au début pour initialiser les données
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateData();
    });
  }

  void _updateData() {
    final routineData = {
      'time': _selectedTime,
      'frequency': _selectedFrequency,
      'formats': List<String>.from(_selectedFormats),
    };
    
    widget.onDataChanged(routineData);
  }

  void _onTimeSelected(String time) {
    setState(() {
      _selectedTime = time;
      _updateData();
    });
  }

  void _onFrequencyChanged(String? frequency) {
    setState(() {
      _selectedFrequency = frequency;
      _updateData();
    });
  }

  void _onFormatToggled(String format) {
    setState(() {
      if (_selectedFormats.contains(format)) {
        _selectedFormats.remove(format);
      } else {
        _selectedFormats.add(format);
      }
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
            'Routine & Rappels',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Organise ton planning pour maximiser tes chances de succès',
            style: TextStyle(
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 32),
          
          // Preferred Time
          Text(
            'Heure préférée pour le sport',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 12),
          Container(
            height: 220,
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.5,
              ),
              itemCount: preferredTimes.length,
              itemBuilder: (context, index) {
                final time = preferredTimes[index];
                return _TimeCard(
                  time: time,
                  selected: _selectedTime == time,
                  onTap: () => _onTimeSelected(time),
                );
              },
            ),
          ),
          
          SizedBox(height: 32),
          
          // Reminder Frequency
          Text(
            'Fréquence des rappels',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 12),
          Column(
            children: reminderFrequencies.map((frequency) {
              return RadioListTile<String>(
                title: Text(frequency),
                value: frequency,
                groupValue: _selectedFrequency,
                onChanged: _onFrequencyChanged,
                contentPadding: EdgeInsets.zero,
              );
            }).toList(),
          ),
          
          SizedBox(height: 32),
          
          // Reminder Formats
          Text(
            'Formats de rappels préférés',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Plusieurs choix possibles',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: reminderFormats.map((format) {
              final isSelected = _selectedFormats.contains(format['type']);
              return FilterChip(
                avatar: Icon(format['icon'], size: 16, color: format['color']),
                label: Text(format['type']),
                selected: isSelected,
                onSelected: (_) => _onFormatToggled(format['type']),
                selectedColor: format['color'].withOpacity(0.1),
                checkmarkColor: format['color'],
                labelStyle: TextStyle(
                  color: isSelected ? format['color'] : Colors.black,
                ),
              );
            }).toList(),
          ),
          
          SizedBox(height: 32),
          
          // Daily Schedule Preview
          if (_selectedTime != null) ...[
            Text(
              'Ton planning typique',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.calendar_today, color: Colors.blue, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Journée type',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.blue[800],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  _ScheduleItem(
                    time: '08:00',
                    activity: 'Petit-déjeuner',
                    icon: Icons.restaurant,
                  ),
                  if (_selectedTime!.contains('matin'))
                    _ScheduleItem(
                      time: '07:00',
                      activity: 'Séance de sport',
                      icon: Icons.fitness_center,
                      isHighlighted: true,
                    ),
                  _ScheduleItem(
                    time: '13:00',
                    activity: 'Déjeuner',
                    icon: Icons.lunch_dining,
                  ),
                  if (_selectedTime!.contains('déjeuner'))
                    _ScheduleItem(
                      time: '12:30',
                      activity: 'Séance de sport',
                      icon: Icons.fitness_center,
                      isHighlighted: true,
                    ),
                  _ScheduleItem(
                    time: '20:00',
                    activity: 'Dîner',
                    icon: Icons.dinner_dining,
                  ),
                  if (_selectedTime!.contains('soir'))
                    _ScheduleItem(
                      time: '19:00',
                      activity: 'Séance de sport',
                      icon: Icons.fitness_center,
                      isHighlighted: true,
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TimeCard extends StatelessWidget {
  final String time;
  final bool selected;
  final VoidCallback onTap;

  const _TimeCard({
    required this.time,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
            time,
            textAlign: TextAlign.center,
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

class _ScheduleItem extends StatelessWidget {
  final String time;
  final String activity;
  final IconData icon;
  final bool isHighlighted;

  const _ScheduleItem({
    required this.time,
    required this.activity,
    required this.icon,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 50,
            child: Text(
              time,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isHighlighted ? Colors.blue[100] : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
color: isHighlighted 
    ? Theme.of(context).primaryColor // Using the theme's primary color for highlighted
    : Colors.grey[300]!, // Default grey for non-highlighted (ensure it's non-null)
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: 16,
                    color: isHighlighted ? Colors.blue : Colors.grey[600],
                  ),
                  SizedBox(width: 8),
                  Text(
                    activity,
                    style: TextStyle(
                      fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.normal,
                      color: isHighlighted ? Colors.blue : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}