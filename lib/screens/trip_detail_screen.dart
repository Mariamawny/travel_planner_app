import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/trip.dart';
import '../services/trip_database.dart';

class TripDetailScreen extends StatelessWidget {
  final DayPlan day;
  final Trip trip;
  const TripDetailScreen({super.key, required this.day, required this.trip});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Day ${day.day}')),
    body: ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Container(
          height: 190,
          decoration: BoxDecoration(
            color: softBlue,
            borderRadius: BorderRadius.circular(24),
          ),
          child: day.place.imageUrl == null
              ? const Icon(
                  Icons.photo_camera_back_outlined,
                  size: 70,
                  color: babyBlue,
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.network(day.place.imageUrl!, fit: BoxFit.cover),
                ),
        ),
        const SizedBox(height: 24),
        Text(
          day.place.name,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: ink,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Colors.amber),
            const SizedBox(width: 8),
            Text(
              day.place.rating?.toStringAsFixed(1) ?? 'Not rated',
              style: const TextStyle(
                color: Colors.blueGrey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          day.place.location,
          style: const TextStyle(color: Colors.blueGrey),
        ),
        const SizedBox(height: 24),
        const Text(
          'A little note for your day',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: ink,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day.place.summary,
          style: const TextStyle(color: Colors.blueGrey, height: 1.6),
        ),
        const SizedBox(height: 28),
        SizedBox(
          height: 52,
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              await TripDatabase().save(trip);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Trip saved successfully.')),
                );
              }
            },
            icon: const Icon(Icons.bookmark_add_outlined),
            label: const Text('Save Trip'),
          ),
        ),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Color(0xFFFFF5F1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            children: [
              Icon(Icons.lightbulb_outline, color: coral),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Leave a little room for spontaneous discoveries.',
                  style: TextStyle(color: ink),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
