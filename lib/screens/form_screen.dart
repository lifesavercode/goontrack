import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../models/session_entry.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _startTime = TimeOfDay.now();
  TimeOfDay _endTime = TimeOfDay.now();

  String _triggerType = 'Stress';
  String _mentalState = 'Neutral';
  String _mood = 'Neutral';
  String _duration = '10min';
  String _satisfaction = 'Medium';
  bool _climaxed = false;
  String _motivationAfter = 'Neutral';
  String _regret = 'None';
  String _toolsUsed = 'None';
  String _location = 'Bedroom';
  String _hydrationLevel = 'Normal';
  String _drugs = 'None';

  final TextEditingController _ssriController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  final List<String> _triggerTypes = [
    'Stress',
    'Boredom',
    'Sexual Arousal',
    'Habit',
    'Insomnia',
    'Alcohol',
    'Loneliness',
    'Procrastination',
    'Other',
  ];

  final List<String> _mentalStates = [
    'Stress',
    'Focus',
    'Neutral',
    'Distracted',
  ];
  final List<String> _moods = [
    'Calm',
    'Neutral',
    'Anxious',
    'Stressed',
    'Sad',
    'Horny',
    'Bored',
    'Happy',
  ];
  final List<String> _durations = [
    '10min',
    '20min',
    '30min',
    '45min',
    '1hr',
    '1.5hr',
    '2hr',
    '2.5hr',
    '3hr+',
  ];
  final List<String> _satisfactionLevels = [
    'Very Low',
    'Low',
    'Medium',
    'High',
    'Very High',
  ];
  final List<String> _motivationLevels = ['Positive', 'Neutral', 'Negative'];
  final List<String> _regretLevels = ['None', 'Mild', 'Moderate', 'Strong'];
  final List<String> _tools = [
    'None',
    'Hands',
    'Lube',
    'Toy',
    'Phone',
    'Computer',
    'Multiple',
  ];
  final List<String> _locations = [
    'Bedroom',
    'Bathroom',
    'Shower',
    'Living Room',
    'Office',
    'Car',
    'Other',
  ];
  final List<String> _hydrationLevels = ['Low', 'Normal', 'High'];
  final List<String> _drugsList = [
    'None',
    'Caffeine',
    'Alcohol',
    'Nicotine',
    'THC',
    'Other',
  ];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context, bool isStart) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStart ? _startTime : _endTime,
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  void _saveEntry() async {
    if (_formKey.currentState!.validate()) {
      final box = Hive.box<SessionEntry>('sessions');

      final entry = SessionEntry(
        date: _selectedDate,
        startTime: _startTime.format(context),
        endTime: _endTime.format(context),
        triggerType: _triggerType,
        mentalState: _mentalState,
        mood: _mood,
        duration: _duration,
        satisfaction: _satisfaction,
        climaxed: _climaxed,
        motivationAfter: _motivationAfter,
        regret: _regret,
        toolsUsed: _toolsUsed,
        location: _location,
        hydrationLevel: _hydrationLevel,
        drugs: _drugs,
        ssriUsage: _ssriController.text,
        notes: _notesController.text,
      );

      await box.add(entry);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Entry saved successfully')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Session Entry')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            ListTile(
              title: const Text('Date'),
              subtitle: Text(DateFormat('MMM dd, yyyy').format(_selectedDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () => _selectDate(context),
            ),
            const Divider(),

            ListTile(
              title: const Text('Start Time'),
              subtitle: Text(_startTime.format(context)),
              trailing: const Icon(Icons.access_time),
              onTap: () => _selectTime(context, true),
            ),

            ListTile(
              title: const Text('End Time'),
              subtitle: Text(_endTime.format(context)),
              trailing: const Icon(Icons.access_time),
              onTap: () => _selectTime(context, false),
            ),
            const Divider(),

            _buildDropdown('Trigger Type', _triggerType, _triggerTypes, (val) {
              setState(() => _triggerType = val!);
            }),

            _buildDropdown('Mental State', _mentalState, _mentalStates, (val) {
              setState(() => _mentalState = val!);
            }),

            _buildDropdown('Mood', _mood, _moods, (val) {
              setState(() => _mood = val!);
            }),

            _buildDropdown('Duration', _duration, _durations, (val) {
              setState(() => _duration = val!);
            }),

            _buildDropdown('Satisfaction', _satisfaction, _satisfactionLevels, (
              val,
            ) {
              setState(() => _satisfaction = val!);
            }),

            SwitchListTile(
              title: const Text('Climaxed'),
              value: _climaxed,
              onChanged: (val) {
                setState(() => _climaxed = val);
              },
            ),

            _buildDropdown(
              'Motivation After',
              _motivationAfter,
              _motivationLevels,
              (val) {
                setState(() => _motivationAfter = val!);
              },
            ),

            _buildDropdown('Regret', _regret, _regretLevels, (val) {
              setState(() => _regret = val!);
            }),

            _buildDropdown('Tools Used', _toolsUsed, _tools, (val) {
              setState(() => _toolsUsed = val!);
            }),

            _buildDropdown('Location', _location, _locations, (val) {
              setState(() => _location = val!);
            }),

            _buildDropdown(
              'Hydration Level',
              _hydrationLevel,
              _hydrationLevels,
              (val) {
                setState(() => _hydrationLevel = val!);
              },
            ),

            _buildDropdown('Drugs', _drugs, _drugsList, (val) {
              setState(() => _drugs = val!);
            }),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: TextFormField(
                controller: _ssriController,
                decoration: const InputDecoration(
                  labelText: 'SSRI Usage (mg)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Free Notes',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 4,
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _saveEntry,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Save Entry', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        items: items.map((String item) {
          return DropdownMenuItem(value: item, child: Text(item));
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  @override
  void dispose() {
    _ssriController.dispose();
    _notesController.dispose();
    super.dispose();
  }
}
