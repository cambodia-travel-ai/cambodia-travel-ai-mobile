import 'dart:math' as math;
import 'package:cambodia_travel_ai_mobile/features/explore_map/models/place_models.dart';

class PlacesApiService {
  // Mock data for development
  static final List<Place> _mockPlaces = [
    // Tourist Attractions
    Place(
      id: '1',
      name: 'Angkor Wat',
      description: 'The largest religious monument in the world and Cambodia\'s most iconic temple complex.',
      address: 'Siem Reap, Cambodia',
      latitude: 13.4125,
      longitude: 103.8670,
      category: PlaceCategory.touristAttractions,
      rating: 4.8,
      reviewCount: 15420,
      imageUrl: 'https://images.unsplash.com/photo-1528181304800-259b08848526?w=800',
      images: [
        'https://images.unsplash.com/photo-1528181304800-259b08848526?w=800',
        'https://images.unsplash.com/photo-1539367628448-4bc5c9d171c8?w=800',
      ],
      openingHours: {
        'monday': '5:00-18:00',
        'tuesday': '5:00-18:00',
        'wednesday': '5:00-18:00',
        'thursday': '5:00-18:00',
        'friday': '5:00-18:00',
        'saturday': '5:00-18:00',
        'sunday': '5:00-18:00',
      },
      amenities: ['UNESCO World Heritage', 'Guided Tours', 'Photography', 'Sunrise Viewing'],
    ),
    Place(
      id: '2',
      name: 'Bayon Temple',
      description: 'Famous for its 216 serene smiling faces carved into 54 towers.',
      address: 'Angkor Thom, Siem Reap',
      latitude: 13.4386,
      longitude: 103.8585,
      category: PlaceCategory.touristAttractions,
      rating: 4.7,
      reviewCount: 8930,
      imageUrl: 'https://images.unsplash.com/photo-1539367628448-4bc5c9d171c8?w=800',
    ),
    Place(
      id: '3',
      name: 'Ta Prohm',
      description: 'The "Tomb Raider Temple" where massive tree roots embrace ancient stones.',
      address: 'Angkor Park, Siem Reap',
      latitude: 13.4335,
      longitude: 103.8970,
      category: PlaceCategory.touristAttractions,
      rating: 4.7,
      reviewCount: 10200,
      imageUrl: 'https://images.unsplash.com/photo-1531472532648-15a5c3c4c8b3?w=800',
    ),
    // Temples
    Place(
      id: '4',
      name: 'Banteay Srei',
      description: 'The "Citadel of Women" - exquisite pink sandstone temple with intricate carvings.',
      address: 'Banteay Srei, Siem Reap',
      latitude: 13.5989,
      longitude: 103.9628,
      category: PlaceCategory.temples,
      rating: 4.6,
      reviewCount: 5670,
      imageUrl: 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=800',
    ),
    Place(
      id: '5',
      name: 'Preah Vihear Temple',
      description: 'Cliff-top temple with stunning views over the Cambodian plains.',
      address: 'Preah Vihear Province',
      latitude: 14.3918,
      longitude: 104.6803,
      category: PlaceCategory.temples,
      rating: 4.5,
      reviewCount: 2340,
      imageUrl: 'https://images.unsplash.com/photo-1515378964220-0e34b8a67927?w=800',
    ),
    // Hotels
    Place(
      id: '6',
      name: 'Park Hyatt Siem Reap',
      description: 'Luxury resort near Angkor Wat with world-class amenities.',
      address: 'Siem Reap, Cambodia',
      latitude: 13.3617,
      longitude: 103.8606,
      category: PlaceCategory.hotels,
      rating: 4.9,
      reviewCount: 2100,
      priceLevel: 4,
      imageUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
      amenities: ['Pool', 'Spa', 'Fine Dining', 'Concierge', 'Free WiFi', 'Airport Shuttle'],
    ),
    Place(
      id: '7',
      name: 'Raffles Hotel Le Royal',
      description: 'Historic luxury hotel in the heart of Phnom Penh.',
      address: 'Phnom Penh, Cambodia',
      latitude: 11.5621,
      longitude: 104.9282,
      category: PlaceCategory.hotels,
      rating: 4.8,
      reviewCount: 3400,
      priceLevel: 4,
      imageUrl: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
      amenities: ['Pool', 'Spa', 'Fine Dining', 'Butler Service', 'Free WiFi', 'Gym'],
    ),
    // Restaurants
    Place(
      id: '8',
      name: 'Cuisine Wat Damnak',
      description: 'Award-winning Cambodian fine dining with seasonal tasting menus.',
      address: 'Siem Reap, Cambodia',
      latitude: 13.3582,
      longitude: 103.8584,
      category: PlaceCategory.restaurants,
      rating: 4.8,
      reviewCount: 1800,
      priceLevel: 3,
      imageUrl: 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
      amenities: ['Vegetarian Options', 'Wine Pairing', 'Private Dining'],
      openingHours: {
        'monday': 'Closed',
        'tuesday': '18:30-22:00',
        'wednesday': '18:30-22:00',
        'thursday': '18:30-22:00',
        'friday': '18:30-22:00',
        'saturday': '18:30-22:00',
        'sunday': '18:30-22:00',
      },
    ),
    Place(
      id: '9',
      name: 'Malobee',
      description: 'Popular spot for authentic Khmer street food in a modern setting.',
      address: 'Siem Reap, Cambodia',
      latitude: 13.3601,
      longitude: 103.8598,
      category: PlaceCategory.restaurants,
      rating: 4.6,
      reviewCount: 3200,
      priceLevel: 1,
      imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800',
      amenities: ['Vegetarian Options', 'Takeout', 'Outdoor Seating'],
      openingHours: {
        'monday': '11:00-21:00',
        'tuesday': '11:00-21:00',
        'wednesday': '11:00-21:00',
        'thursday': '11:00-21:00',
        'friday': '11:00-21:00',
        'saturday': '11:00-21:00',
        'sunday': '11:00-21:00',
      },
    ),
    // Museums
    Place(
      id: '10',
      name: 'Tuol Sleng Genocide Museum (S-21)',
      description: 'Former high school turned prison - a sobering reminder of Cambodia\'s tragic history.',
      address: 'Phnom Penh, Cambodia',
      latitude: 11.5483,
      longitude: 104.9134,
      category: PlaceCategory.museums,
      rating: 4.7,
      reviewCount: 9800,
      priceLevel: 1,
      imageUrl: 'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=800',
      openingHours: {
        'monday': '8:00-17:00',
        'tuesday': '8:00-17:00',
        'wednesday': '8:00-17:00',
        'thursday': '8:00-17:00',
        'friday': '8:00-17:00',
        'saturday': '8:00-17:00',
        'sunday': '8:00-17:00',
      },
    ),
    Place(
      id: '11',
      name: 'National Museum of Cambodia',
      description: 'Home to the world\'s finest collection of Khmer sculpture and artifacts.',
      address: 'Phnom Penh, Cambodia',
      latitude: 11.5686,
      longitude: 104.9318,
      category: PlaceCategory.museums,
      rating: 4.5,
      reviewCount: 4500,
      priceLevel: 1,
      imageUrl: 'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=800',
    ),
    // Shopping
    Place(
      id: '12',
      name: 'Old Market (Phsar Chas)',
      description: 'Vibrant traditional market with local crafts, silk, spices, and souvenirs.',
      address: 'Siem Reap, Cambodia',
      latitude: 13.3627,
      longitude: 103.8587,
      category: PlaceCategory.shopping,
      rating: 4.3,
      reviewCount: 6700,
      priceLevel: 1,
      imageUrl: 'https://images.unsplash.com/photo-1555992336-5b6d6a3b8b8b?w=800',
      openingHours: {
        'monday': '7:00-18:00',
        'tuesday': '7:00-18:00',
        'wednesday': '7:00-18:00',
        'thursday': '7:00-18:00',
        'friday': '7:00-18:00',
        'saturday': '7:00-18:00',
        'sunday': '7:00-18:00',
      },
    ),
    Place(
      id: '13',
      name: 'Russian Market (Phsar Toul Tom Poung)',
      description: 'Popular market for antiques, textiles, jewelry, and local products.',
      address: 'Phnom Penh, Cambodia',
      latitude: 11.5489,
      longitude: 104.9042,
      category: PlaceCategory.shopping,
      rating: 4.4,
      reviewCount: 5200,
      priceLevel: 1,
      imageUrl: 'https://images.unsplash.com/photo-1555992336-5b6d6a3b8b8b?w=800',
    ),
  ];

  /// Get all places with optional category filter
  static Future<List<Place>> getPlaces({PlaceCategory? category}) async {
    // TODO: Replace with real API call
    // final queryParams = category != null ? {'category': category.apiValue} : {};
    // final response = await ApiClient.get(ApiConstants.destinationsEndpoint, queryParameters: queryParams);
    // return (response as List).map((e) => Place.fromJson(e)).toList();
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (category != null) {
      return _mockPlaces.where((p) => p.category == category).toList();
    }
    return List.from(_mockPlaces);
  }

  /// Get nearby places based on location
  static Future<NearbyPlacesResponse> getNearbyPlaces({
    required double latitude,
    required double longitude,
    double radiusKm = 10,
    PlaceCategory? category,
  }) async {
    // TODO: Replace with real API call
    // final queryParams = {
    //   'latitude': latitude,
    //   'longitude': longitude,
    //   'radius_km': radiusKm,
    //   if (category != null) 'category': category.apiValue,
    // };
    // final response = await ApiClient.get(ApiConstants.nearbyPlacesEndpoint, queryParameters: queryParams);
    // return NearbyPlacesResponse.fromJson(response);
    
    await Future.delayed(const Duration(milliseconds: 800));
    
    var places = _mockPlaces.where((p) {
      final distance = _calculateDistance(latitude, longitude, p.latitude, p.longitude);
      return distance <= radiusKm && (category == null || p.category == category);
    }).toList();
    
    // Add distance to each place
    places = places.map((p) => p.copyWith(distance: _calculateDistance(latitude, longitude, p.latitude, p.longitude))).toList();
    places.sort((a, b) => a.distance.compareTo(b.distance));
    
    return NearbyPlacesResponse(
      places: places,
      centerLatitude: latitude,
      centerLongitude: longitude,
      radiusKm: radiusKm,
    );
  }

  /// Search places by name
  static Future<List<Place>> searchPlaces(String query) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.get('${ApiConstants.destinationsEndpoint}/search', queryParameters: {'q': query});
    // return (response as List).map((e) => Place.fromJson(e)).toList();
    
    await Future.delayed(const Duration(milliseconds: 300));
    
    final lowerQuery = query.toLowerCase();
    return _mockPlaces.where((p) => 
      p.name.toLowerCase().contains(lowerQuery) ||
      p.description.toLowerCase().contains(lowerQuery) ||
      p.address.toLowerCase().contains(lowerQuery)
    ).toList();
  }

  /// Get place details by ID
  static Future<Place?> getPlaceDetails(String placeId) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.get('${ApiConstants.destinationsEndpoint}/$placeId');
    // return Place.fromJson(response);
    
    await Future.delayed(const Duration(milliseconds: 200));
    
    try {
      return _mockPlaces.firstWhere((p) => p.id == placeId);
    } catch (_) {
      return null;
    }
  }

  /// Toggle favorite status
  static Future<Place> toggleFavorite(String placeId, bool isFavorite) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.post('${ApiConstants.destinationsEndpoint}/$placeId/favorite', data: {'is_favorite': isFavorite});
    // return Place.fromJson(response);
    
    await Future.delayed(const Duration(milliseconds: 200));
    
    final place = _mockPlaces.firstWhere((p) => p.id == placeId);
    return place.copyWith(isFavorite: isFavorite);
  }

  static double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const earthRadius = 6371.0; // km
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a = 
        (dLat / 2).sin() * (dLat / 2).sin() +
        _degToRad(lat1).cos() * _degToRad(lat2).cos() * 
        (dLon / 2).sin() * (dLon / 2).sin();
    final c = 2 * (a.sqrt()).asin();
    return earthRadius * c;
  }

  static double _degToRad(double deg) => deg * (3.14159265359 / 180.0);
}

extension DoubleExtensions on double {
  double sin() => math.sin(this);
  double cos() => math.cos(this);
  double sqrt() => math.sqrt(this);
  double asin() => math.asin(this);
}