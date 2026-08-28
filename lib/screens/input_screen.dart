import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/trip.dart';
import '../services/travel_api_service.dart';
import 'results_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});
  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final formKey = GlobalKey<FormState>();
  final destination = TextEditingController(text: 'Cairo');
  final budget = TextEditingController(text: '1200');
  final interestOptions = const [
    'Beaches',
    'History',
    'Food',
    'Shopping',
    'Nature',
    'Museums',
  ];
  final selectedInterests = <String>{'History', 'Food', 'Nature'};
  int days = 4;
  bool loading = false;
  String? errorMessage;

  Future<void> generateTrip() async {
    if (!formKey.currentState!.validate()) return;
    if (selectedInterests.isEmpty) {
      setState(() => errorMessage = 'Choose at least one interest.');
      return;
    }
    setState(() => loading = true);
    setState(() => errorMessage = null);
    try {
      final places = await TravelApiService().fetchPlaces(
        destination.text.trim(),
        selectedInterests.join(', '),
      );
      final trip = Trip(
        destination: destination.text.trim(),
        days: days,
        budget: double.parse(budget.text),
        interests: selectedInterests.join(', '),
        plan: List.generate(
          days,
          (index) => DayPlan(index + 1, places[index % places.length]),
        ),
      );
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ResultsScreen(trip: trip)),
      );
    } catch (_) {
      if (mounted) {
        setState(
          () => errorMessage =
              'Unable to load places. Check your internet and try again.',
        );
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    destination.dispose();
    budget.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'Create your trip',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    body: Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
        children: [
          const Text(
            'A few details, then off you go.',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: ink,
            ),
          ),
          const SizedBox(height: 28),
          _label('Where to?'),
          TextFormField(
            controller: destination,
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Enter a destination.'
                : null,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.location_on_outlined),
              hintText: 'City or country',
            ),
          ),
          const SizedBox(height: 20),
          _label('What is your budget?'),
          TextFormField(
            controller: budget,
            keyboardType: TextInputType.number,
            validator: (value) {
              final amount = double.tryParse(value ?? '');
              return amount == null || amount <= 0
                  ? 'Enter a valid budget.'
                  : null;
            },
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.payments_outlined),
              suffixText: 'USD',
              hintText: '1200',
            ),
          ),
          const SizedBox(height: 20),
          _label('How many days?'),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: softBlue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_month_outlined, color: babyBlue),
                Expanded(
                  child: Slider(
                    value: days.toDouble(),
                    min: 2,
                    max: 10,
                    divisions: 8,
                    activeColor: babyBlue,
                    onChanged: (value) => setState(() => days = value.round()),
                  ),
                ),
                Text(
                  '$days days',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: ink,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _label('Your interests'),
          ...interestOptions.map(
            (interest) => CheckboxListTile(
              value: selectedInterests.contains(interest),
              title: Text(interest),
              contentPadding: EdgeInsets.zero,
              activeColor: babyBlue,
              checkColor: ink,
              onChanged: (checked) => setState(() {
                if (checked == true) {
                  selectedInterests.add(interest);
                } else {
                  selectedInterests.remove(interest);
                }
              }),
            ),
          ),
          if (errorMessage != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                  TextButton.icon(
                    onPressed: loading ? null : generateTrip,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Try Again'),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 30),
          SizedBox(
            height: 56,
            child: ElevatedButton.icon(
              onPressed: loading ? null : generateTrip,
              icon: loading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.auto_awesome),
              label: Text(
                loading ? 'Finding lovely places...' : 'Build my itinerary',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: babyBlue,
                foregroundColor: ink,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _label(String value) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      value,
      style: const TextStyle(fontWeight: FontWeight.bold, color: ink),
    ),
  );
}
