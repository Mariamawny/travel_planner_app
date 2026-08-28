import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../app_theme.dart';
import '../models/trip.dart';
import '../services/travel_api_service.dart';

class TripMapScreen extends StatefulWidget {
  final Trip trip;
  const TripMapScreen({super.key, required this.trip});

  @override
  State<TripMapScreen> createState() => _TripMapScreenState();
}

class _TripMapScreenState extends State<TripMapScreen> {
  late final Future<LatLng> _centerFuture;

  @override
  void initState() {
    super.initState();
    _centerFuture = _loadCenter();
  }

  Future<LatLng> _loadCenter() async {
    final coordinates = await TravelApiService().geocodePlace(
      widget.trip.destination,
    );
    return coordinates == null
        ? const LatLng(30.0444, 31.2357)
        : LatLng(coordinates.latitude, coordinates.longitude);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'Trip map',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    body: FutureBuilder<LatLng>(
      future: _centerFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final center = snapshot.data!;
        final points = widget.trip.plan
            .where(
              (day) =>
                  day.place.latitude != null && day.place.longitude != null,
            )
            .map((day) => LatLng(day.place.latitude!, day.place.longitude!))
            .toList();
        return Column(
          children: [
            Expanded(
              child: FlutterMap(
                options: MapOptions(initialCenter: center, initialZoom: 11),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.rehlaty.app',
                  ),
                  RichAttributionWidget(
                    attributions: [TextSourceAttribution('OpenStreetMap')],
                  ),
                  MarkerLayer(
                    markers: points.asMap().entries.map((entry) {
                      final day = widget.trip.plan.firstWhere(
                        (item) =>
                            item.place.latitude == entry.value.latitude &&
                            item.place.longitude == entry.value.longitude,
                      );
                      return Marker(
                        point: entry.value,
                        width: 44,
                        height: 44,
                        child: Container(
                          decoration: BoxDecoration(
                            color: babyBlue,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                          ),
                          child: Center(
                            child: Text(
                              '${day.day}',
                              style: const TextStyle(
                                color: ink,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.trip.destination} highlights',
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 62,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.trip.plan.length,
                      itemBuilder: (context, index) => Container(
                        width: 155,
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: softBlue,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          'Day ${widget.trip.plan[index].day}\n${widget.trip.plan[index].place.category}',
                          style: const TextStyle(
                            color: ink,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    ),
  );
}
