enum TravelStyle {
  adventure,
  relaxation,
  culture,
  nature,
  family,
}

extension TravelStyleExtension on TravelStyle {
  String get displayName {
    switch (this) {
      case TravelStyle.adventure:
        return 'Adventure';
      case TravelStyle.relaxation:
        return 'Relaxation';
      case TravelStyle.culture:
        return 'Culture';
      case TravelStyle.nature:
        return 'Nature';
      case TravelStyle.family:
        return 'Family';
    }
  }

  String get icon {
    switch (this) {
      case TravelStyle.adventure:
        return '🏔️';
      case TravelStyle.relaxation:
        return '🏖️';
      case TravelStyle.culture:
        return '🏛️';
      case TravelStyle.nature:
        return '🌿';
      case TravelStyle.family:
        return '👨‍👩‍👧‍👦';
    }
  }

  static TravelStyle fromString(String value) {
    switch (value.toLowerCase()) {
      case 'adventure':
        return TravelStyle.adventure;
      case 'relaxation':
        return TravelStyle.relaxation;
      case 'culture':
        return TravelStyle.culture;
      case 'nature':
        return TravelStyle.nature;
      case 'family':
        return TravelStyle.family;
      default:
        return TravelStyle.culture;
    }
  }
}

// Helper to call fromString on the enum
TravelStyle travelStyleFromString(String value) => TravelStyleExtension.fromString(value);

class TripPlanRequest {
  final String destination;
  final String startingLocation;
  final DateTime travelDate;
  final int numberOfDays;
  final int numberOfTravelers;
  final double budget;
  final TravelStyle travelStyle;
  final String additionalPreferences;

  TripPlanRequest({
    required this.destination,
    required this.startingLocation,
    required this.travelDate,
    required this.numberOfDays,
    required this.numberOfTravelers,
    required this.budget,
    required this.travelStyle,
    this.additionalPreferences = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'destination': destination,
      'starting_location': startingLocation,
      'travel_date': travelDate.toIso8601String().split('T')[0],
      'number_of_days': numberOfDays,
      'number_of_travelers': numberOfTravelers,
      'budget': budget,
      'travel_style': travelStyle.name,
      'additional_preferences': additionalPreferences,
    };
  }

  factory TripPlanRequest.fromJson(Map<String, dynamic> json) {
    return TripPlanRequest(
      destination: json['destination'] as String,
      startingLocation: json['starting_location'] as String,
      travelDate: DateTime.parse(json['travel_date'] as String),
      numberOfDays: json['number_of_days'] as int,
      numberOfTravelers: json['number_of_travelers'] as int,
      budget: (json['budget'] as num).toDouble(),
      travelStyle: travelStyleFromString(json['travel_style'] as String),
      additionalPreferences: json['additional_preferences'] as String? ?? '',
    );
  }
}

class DailyPlan {
  final int day;
  final String title;
  final String description;
  final List<Activity> activities;
  final String? accommodation;
  final double estimatedCost;

  DailyPlan({
    required this.day,
    required this.title,
    required this.description,
    required this.activities,
    this.accommodation,
    required this.estimatedCost,
  });

  factory DailyPlan.fromJson(Map<String, dynamic> json) {
    return DailyPlan(
      day: json['day'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      activities: (json['activities'] as List<dynamic>?)
          ?.map((e) => Activity.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      accommodation: json['accommodation'] as String?,
      estimatedCost: (json['estimated_cost'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'title': title,
      'description': description,
      'activities': activities.map((e) => e.toJson()).toList(),
      'accommodation': accommodation,
      'estimated_cost': estimatedCost,
    };
  }
}

class Activity {
  final String time;
  final String title;
  final String description;
  final String location;
  final String? imageUrl;
  final double? latitude;
  final double? longitude;
  final double estimatedCost;
  final String category;

  Activity({
    required this.time,
    required this.title,
    required this.description,
    required this.location,
    this.imageUrl,
    this.latitude,
    this.longitude,
    required this.estimatedCost,
    required this.category,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      time: json['time'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      imageUrl: json['image_url'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      estimatedCost: (json['estimated_cost'] as num?)?.toDouble() ?? 0.0,
      category: json['category'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'title': title,
      'description': description,
      'location': location,
      'image_url': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
      'estimated_cost': estimatedCost,
      'category': category,
    };
  }
}

class GeneratedTrip {
  final String id;
  final String title;
  final String destination;
  final DateTime startDate;
  final int numberOfDays;
  final int numberOfTravelers;
  final double totalBudget;
  final TravelStyle travelStyle;
  final List<DailyPlan> dailyPlans;
  final DateTime createdAt;
  final bool isSaved;

  GeneratedTrip({
    required this.id,
    required this.title,
    required this.destination,
    required this.startDate,
    required this.numberOfDays,
    required this.numberOfTravelers,
    required this.totalBudget,
    required this.travelStyle,
    required this.dailyPlans,
    required this.createdAt,
    this.isSaved = false,
  });

  double get totalEstimatedCost => dailyPlans.fold(0, (sum, day) => sum + day.estimatedCost);

  factory GeneratedTrip.fromJson(Map<String, dynamic> json) {
    return GeneratedTrip(
      id: json['id'] as String,
      title: json['title'] as String,
      destination: json['destination'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      numberOfDays: json['number_of_days'] as int,
      numberOfTravelers: json['number_of_travelers'] as int,
      totalBudget: (json['total_budget'] as num).toDouble(),
      travelStyle: travelStyleFromString(json['travel_style'] as String),
      dailyPlans: (json['daily_plans'] as List<dynamic>?)
          ?.map((e) => DailyPlan.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      createdAt: DateTime.parse(json['created_at'] as String),
      isSaved: json['is_saved'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'destination': destination,
      'start_date': startDate.toIso8601String(),
      'number_of_days': numberOfDays,
      'number_of_travelers': numberOfTravelers,
      'total_budget': totalBudget,
      'travel_style': travelStyle.name,
      'daily_plans': dailyPlans.map((e) => e.toJson()).toList(),
      'created_at': createdAt.toIso8601String(),
      'is_saved': isSaved,
    };
  }
}