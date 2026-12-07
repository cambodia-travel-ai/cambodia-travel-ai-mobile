import 'package:cambodia_travel_ai_mobile/features/trip_planner/models/trip_models.dart';

class TripPlannerApiService {
  // Mock data for development
  static GeneratedTrip _createMockTrip(TripPlanRequest request) {
    final dailyPlans = <DailyPlan>[];
    
    for (int i = 1; i <= request.numberOfDays; i++) {
      dailyPlans.add(
        DailyPlan(
          day: i,
          title: 'Day $i: ${_getDayTitle(request.destination, i, request.travelStyle)}',
          description: _getDayDescription(request.destination, i, request.travelStyle),
          activities: _getDayActivities(request.destination, i, request.travelStyle),
          accommodation: i < request.numberOfDays ? 'Hotel in ${request.destination}' : null,
          estimatedCost: request.budget / request.numberOfDays * (0.8 + (i * 0.1)),
        ),
      );
    }

    return GeneratedTrip(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: '${request.numberOfDays}-Day ${request.destination} Trip',
      destination: request.destination,
      startDate: request.travelDate,
      numberOfDays: request.numberOfDays,
      numberOfTravelers: request.numberOfTravelers,
      totalBudget: request.budget,
      travelStyle: request.travelStyle,
      dailyPlans: dailyPlans,
      createdAt: DateTime.now(),
    );
  }

  static String _getDayTitle(String destination, int day, TravelStyle style) {
    if (destination.toLowerCase().contains('siem reap') || destination.toLowerCase().contains('angkor')) {
      switch (day) {
        case 1: return 'Angkor Wat Sunrise & Ancient Temples';
        case 2: return 'Hidden Gems & Local Culture';
        case 3: return 'Floating Villages & Sunset';
        default: return 'Explore More Temples';
      }
    }
    if (destination.toLowerCase().contains('phnom penh')) {
      switch (day) {
        case 1: return 'Royal Palace & Riverside';
        case 2: return 'History & Markets';
        case 3: return 'Culinary Adventure';
        default: return 'City Exploration';
      }
    }
    return 'Day $day: Discover $destination';
  }

  static String _getDayDescription(String destination, int day, TravelStyle style) {
    final styleDesc = {
      TravelStyle.adventure: 'packed with thrilling activities and off-the-beaten-path discoveries',
      TravelStyle.relaxation: 'focused on wellness, spas, and peaceful moments',
      TravelStyle.culture: 'deep diving into local traditions, history, and arts',
      TravelStyle.nature: 'immersed in natural beauty and wildlife encounters',
      TravelStyle.family: 'fun for all ages with kid-friendly activities',
    };
    return 'A day $styleDesc[style] in $destination.';
  }

  static List<Activity> _getDayActivities(String destination, int day, TravelStyle style) {
    final activities = <Activity>[];
    
    if (destination.toLowerCase().contains('siem reap') || destination.toLowerCase().contains('angkor')) {
      switch (day) {
        case 1:
          activities.addAll([
            Activity(
              time: '05:00',
              title: 'Angkor Wat Sunrise',
              description: 'Watch the sunrise over the iconic Angkor Wat temple',
              location: 'Angkor Wat',
              latitude: 13.4125,
              longitude: 103.8670,
              estimatedCost: 0,
              category: 'Temple',
            ),
            Activity(
              time: '08:00',
              title: 'Breakfast at Local Cafe',
              description: 'Enjoy traditional Khmer breakfast',
              location: 'Siem Reap Town',
              estimatedCost: 10,
              category: 'Food',
            ),
            Activity(
              time: '09:00',
              title: 'Angkor Thom & Bayon Temple',
              description: 'Explore the ancient city with famous smiling faces',
              location: 'Angkor Thom',
              latitude: 13.4386,
              longitude: 103.8585,
              estimatedCost: 0,
              category: 'Temple',
            ),
            Activity(
              time: '12:00',
              title: 'Lunch',
              description: 'Local restaurant near temples',
              location: 'Angkor Park',
              estimatedCost: 15,
              category: 'Food',
            ),
            Activity(
              time: '14:00',
              title: 'Ta Prohm (Tomb Raider Temple)',
              description: 'Famous temple intertwined with massive tree roots',
              location: 'Ta Prohm',
              latitude: 13.4335,
              longitude: 103.8970,
              estimatedCost: 0,
              category: 'Temple',
            ),
            Activity(
              time: '17:00',
              title: 'Sunset at Phnom Bakheng',
              description: 'Panoramic sunset views over Angkor Archaeological Park',
              location: 'Phnom Bakheng',
              latitude: 13.4183,
              longitude: 103.8618,
              estimatedCost: 0,
              category: 'Viewpoint',
            ),
          ]);
          break;
        case 2:
          activities.addAll([
            Activity(
              time: '08:00',
              title: 'Banteay Srei (Citadel of Women)',
              description: 'Exquisite pink sandstone temple with intricate carvings',
              location: 'Banteay Srei',
              latitude: 13.5989,
              longitude: 103.9628,
              estimatedCost: 0,
              category: 'Temple',
            ),
            Activity(
              time: '11:00',
              title: 'Landmine Museum',
              description: 'Learn about Cambodia\'s history and recovery',
              location: 'Banteay Srei Area',
              estimatedCost: 5,
              category: 'Museum',
            ),
            Activity(
              time: '13:00',
              title: 'Lunch at Local Village',
              description: 'Authentic Khmer family-style meal',
              location: 'Local Village',
              estimatedCost: 20,
              category: 'Food',
            ),
            Activity(
              time: '15:00',
              title: 'Traditional Craft Workshop',
              description: 'Learn stone carving or silk weaving',
              location: 'Artisan Village',
              estimatedCost: 25,
              category: 'Culture',
            ),
          ]);
          break;
        case 3:
          activities.addAll([
            Activity(
              time: '07:00',
              title: 'Kompong Phluk Floating Village',
              description: 'Boat tour through stilted houses on Tonle Sap Lake',
              location: 'Kompong Phluk',
              latitude: 13.0433,
              longitude: 103.9989,
              estimatedCost: 30,
              category: 'Nature',
            ),
            Activity(
              time: '12:00',
              title: 'Lunch on the Lake',
              description: 'Fresh seafood at floating restaurant',
              location: 'Tonle Sap Lake',
              estimatedCost: 25,
              category: 'Food',
            ),
            Activity(
              time: '15:00',
              title: 'Old Market & Pub Street',
              description: 'Shopping and evening entertainment',
              location: 'Siem Reap Town',
              estimatedCost: 0,
              category: 'Shopping',
            ),
          ]);
          break;
      }
    } else {
      // Generic activities for other destinations
      activities.addAll([
        Activity(
          time: '09:00',
          title: 'Morning Exploration',
          description: 'Discover the main attractions of $destination',
          location: destination,
          estimatedCost: 20,
          category: 'Sightseeing',
        ),
        Activity(
          time: '13:00',
          title: 'Local Lunch',
          description: 'Try authentic Cambodian cuisine',
          location: destination,
          estimatedCost: 15,
          category: 'Food',
        ),
        Activity(
          time: '15:00',
          title: 'Afternoon Activity',
          description: 'Cultural or nature experience based on your travel style',
          location: destination,
          estimatedCost: 25,
          category: 'Experience',
        ),
      ]);
    }

    return activities;
  }

  /// Generate a trip plan using AI
  static Future<GeneratedTrip> generateTrip(TripPlanRequest request) async {
    // TODO: Replace with real API call when backend is ready
    // final response = await ApiClient.post(
    //   ApiConstants.tripPlannerEndpoint,
    //   data: request.toJson(),
    // );
    // return GeneratedTrip.fromJson(response);

    // Mock implementation with simulated delay
    await Future.delayed(const Duration(seconds: 3));
    
    return _createMockTrip(request);
  }

  /// Get saved trips
  static Future<List<GeneratedTrip>> getSavedTrips() async {
    // TODO: Replace with real API call
    // final response = await ApiClient.get(ApiConstants.savedTripsEndpoint);
    // return (response as List).map((e) => GeneratedTrip.fromJson(e)).toList();
    
    return [];
  }

  /// Save a generated trip
  static Future<GeneratedTrip> saveTrip(GeneratedTrip trip) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.post(
    //   ApiConstants.savedTripsEndpoint,
    //   data: trip.toJson(),
    // );
    // return GeneratedTrip.fromJson(response);
    
    return trip.copyWith(isSaved: true);
  }

  /// Delete a saved trip
  static Future<void> deleteSavedTrip(String tripId) async {
    // TODO: Replace with real API call
    // await ApiClient.delete('${ApiConstants.savedTripsEndpoint}/$tripId');
  }

  /// Update a saved trip
  static Future<GeneratedTrip> updateSavedTrip(GeneratedTrip trip) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.put(
    //   '${ApiConstants.savedTripsEndpoint}/${trip.id}',
    //   data: trip.toJson(),
    // );
    // return GeneratedTrip.fromJson(response);
    
    return trip;
  }
}

// Extension to add copyWith to GeneratedTrip
extension GeneratedTripExtension on GeneratedTrip {
  GeneratedTrip copyWith({
    String? id,
    String? title,
    String? destination,
    DateTime? startDate,
    int? numberOfDays,
    int? numberOfTravelers,
    double? totalBudget,
    TravelStyle? travelStyle,
    List<DailyPlan>? dailyPlans,
    DateTime? createdAt,
    bool? isSaved,
  }) {
    return GeneratedTrip(
      id: id ?? this.id,
      title: title ?? this.title,
      destination: destination ?? this.destination,
      startDate: startDate ?? this.startDate,
      numberOfDays: numberOfDays ?? this.numberOfDays,
      numberOfTravelers: numberOfTravelers ?? this.numberOfTravelers,
      totalBudget: totalBudget ?? this.totalBudget,
      travelStyle: travelStyle ?? this.travelStyle,
      dailyPlans: dailyPlans ?? this.dailyPlans,
      createdAt: createdAt ?? this.createdAt,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}