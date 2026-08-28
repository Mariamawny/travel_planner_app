import 'dart:convert';

class Place {
  final String name;
  final String country;
  final String summary;
  final String category;
  final String? imageUrl;
  final double? rating;
  final String location;
  final double? latitude;
  final double? longitude;

  const Place({
    required this.name,
    required this.country,
    required this.summary,
    required this.category,
    this.imageUrl,
    this.rating,
    required this.location,
    this.latitude,
    this.longitude,
  });

  factory Place.fromApi(
    Map<String, dynamic> json,
    String destination,
    String category, {
    double? latitude,
    double? longitude,
    String? imageUrl,
    double? rating,
  }) {
    return Place(
      name: json['title'] as String? ?? destination,
      country: destination,
      summary:
          json['extract'] as String? ??
          'A lovely place to discover at your own pace.',
      category: category,
      imageUrl: imageUrl ?? json['thumbnail']?['source'] as String?,
      rating: rating,
      location: destination,
      latitude: latitude,
      longitude: longitude,
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'country': country,
    'summary': summary,
    'category': category,
    'imageUrl': imageUrl,
    'rating': rating,
    'location': location,
    'latitude': latitude,
    'longitude': longitude,
  };

  factory Place.fromJson(Map<String, dynamic> json) => Place(
    name: json['name'] as String,
    country: json['country'] as String,
    summary: json['summary'] as String,
    category: json['category'] as String,
    imageUrl: json['imageUrl'] as String?,
    rating: (json['rating'] as num?)?.toDouble(),
    location: json['location'] as String? ?? json['country'] as String,
    latitude: (json['latitude'] as num?)?.toDouble(),
    longitude: (json['longitude'] as num?)?.toDouble(),
  );
}

class DayPlan {
  final int day;
  final Place place;
  const DayPlan(this.day, this.place);

  Map<String, dynamic> toJson() => {'day': day, 'place': place.toJson()};
  factory DayPlan.fromJson(Map<String, dynamic> json) => DayPlan(
    json['day'] as int,
    Place.fromJson(Map<String, dynamic>.from(json['place'] as Map)),
  );
}

class Trip {
  final String destination;
  final int days;
  final double budget;
  final String interests;
  final List<DayPlan> plan;

  const Trip({
    required this.destination,
    required this.days,
    required this.budget,
    required this.interests,
    required this.plan,
  });

  String toJson() => jsonEncode({
    'destination': destination,
    'days': days,
    'budget': budget,
    'interests': interests,
    'plan': plan.map((item) => item.toJson()).toList(),
  });

  factory Trip.fromJson(String value) {
    final json = jsonDecode(value) as Map<String, dynamic>;
    return Trip(
      destination: json['destination'] as String,
      days: json['days'] as int,
      budget: (json['budget'] as num).toDouble(),
      interests: json['interests'] as String,
      plan: (json['plan'] as List)
          .map(
            (item) => DayPlan.fromJson(Map<String, dynamic>.from(item as Map)),
          )
          .toList(),
    );
  }
}
