import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../widgets/plane_logo.dart';
import 'input_screen.dart';
import 'saved_trips_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            const Center(
              child: Column(
                children: [
                  PlaneLogo(size: 150),
                  SizedBox(height: 24),
                  Text(
                    'Rehlaty',
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w800,
                      color: ink,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your little guide to big adventures',
                    style: TextStyle(color: Colors.blueGrey, fontSize: 16),
                  ),
                ],
              ),
            ),
            const Spacer(),
            const Text(
              'Plan it. Pack it. Live it.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: ink,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tell us what makes you happy, and we will shape a trip around it.',
              style: TextStyle(color: Colors.blueGrey, height: 1.4),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const InputScreen()),
                ),
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text(
                  'Start planning',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
            const SizedBox(height: 18),
            Center(
              child: TextButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SavedTripsScreen()),
                ),
                icon: const Icon(
                  Icons.bookmark_outline_rounded,
                  color: babyBlue,
                ),
                label: const Text(
                  'View saved trips',
                  style: TextStyle(color: ink),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    ),
  );
}
