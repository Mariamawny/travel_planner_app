import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/trip.dart';
import '../services/trip_database.dart';
import '../widgets/plane_logo.dart';
import 'results_screen.dart';

class SavedTripsScreen extends StatefulWidget {
  const SavedTripsScreen({super.key});
  @override
  State<SavedTripsScreen> createState() => _SavedTripsScreenState();
}

class _SavedTripsScreenState extends State<SavedTripsScreen> {
  late Future<List<Trip>> trips;
  @override
  void initState() {
    super.initState();
    trips = TripDatabase().all();
  }

  Future<void> clearTrips() async {
    await TripDatabase().clear();
    if (mounted) setState(() => trips = TripDatabase().all());
  }

  Future<void> deleteTrip(Trip trip) async {
    await TripDatabase().delete(trip);
    if (mounted) setState(() => trips = TripDatabase().all());
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'Saved trips',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          onPressed: clearTrips,
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Clear saved trips',
        ),
      ],
    ),
    body: FutureBuilder<List<Trip>>(
      future: trips,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Unable to load saved trips. Please try again.'),
            );
          }
          return const Center(
            child: CircularProgressIndicator(color: babyBlue),
          );
        }
        if (snapshot.data!.isEmpty) {
          return const _EmptySaved();
        }
        return ListView(
          padding: const EdgeInsets.all(20),
          children: snapshot.data!
              .map(
                (trip) => Card(
                  color: softBlue,
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 14),
                  child: ListTile(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ResultsScreen(trip: trip),
                      ),
                    ),
                    leading: const Icon(
                      Icons.travel_explore,
                      color: babyBlue,
                      size: 32,
                    ),
                    title: Text(
                      trip.destination,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: ink,
                      ),
                    ),
                    subtitle: Text('${trip.days} days  ·  ${trip.interests}'),
                    trailing: IconButton(
                      onPressed: () => deleteTrip(trip),
                      icon: const Icon(Icons.delete_outline, color: ink),
                      tooltip: 'Delete trip',
                    ),
                  ),
                ),
              )
              .toList(),
        );
      },
    ),
  );
}

class _EmptySaved extends StatelessWidget {
  const _EmptySaved();
  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(36),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PlaneLogo(size: 100),
          SizedBox(height: 20),
          Text(
            'No trips yet',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: ink,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Your favorite itineraries will land here.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.blueGrey),
          ),
        ],
      ),
    ),
  );
}
