import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/trip.dart';
import '../services/trip_database.dart';
import 'trip_detail_screen.dart';
import 'trip_map_screen.dart';

class ResultsScreen extends StatefulWidget {
  final Trip trip;
  const ResultsScreen({super.key, required this.trip});
  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  bool saved = false;
  Future<void> saveTrip() async {
    await TripDatabase().save(widget.trip);
    if (mounted) setState(() => saved = true);
  }

  void openDay(DayPlan day) => Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => TripDetailScreen(day: day, trip: widget.trip),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'Your itinerary',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => TripMapScreen(trip: widget.trip)),
          ),
          icon: const Icon(Icons.map_outlined),
          tooltip: 'Open map',
        ),
        IconButton(
          onPressed: saved ? null : saveTrip,
          icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
          tooltip: 'Save trip',
        ),
      ],
    ),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.trip.destination,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: ink,
                ),
              ),
              Text(
                '${widget.trip.days} days  ·  ${widget.trip.interests}',
                style: const TextStyle(color: Colors.blueGrey),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: ink,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.flight_takeoff_rounded,
                      color: babyBlue,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'A trip made for you',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '\$${widget.trip.budget.toStringAsFixed(0)} total budget',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Day by day',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: ink,
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
            itemCount: widget.trip.plan.length,
            itemBuilder: (context, index) {
              final day = widget.trip.plan[index];
              return _DayCard(day: day, onTap: () => openDay(day));
            },
          ),
        ),
      ],
    ),
  );
}

class _DayCard extends StatelessWidget {
  final DayPlan day;
  final VoidCallback onTap;
  const _DayCard({required this.day, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    elevation: 0,
    margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: Color(0xFFE2F2F8)),
    ),
    child: ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.all(14),
      leading: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: softBlue,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(
            '${day.day}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: ink,
            ),
          ),
        ),
      ),
      title: Text(
        day.place.name,
        style: const TextStyle(fontWeight: FontWeight.bold, color: ink),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          day.place.category,
          style: const TextStyle(color: Colors.blueGrey),
        ),
      ),
      trailing: const Icon(Icons.chevron_right_rounded, color: babyBlue),
    ),
  );
}
