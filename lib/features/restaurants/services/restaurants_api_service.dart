import 'dart:math' as math;
import 'package:cambodia_travel_ai_mobile/features/restaurants/models/restaurant_models.dart';

class RestaurantsApiService {
  // Mock data for development
  static final List<Restaurant> _mockRestaurants = [
    Restaurant(
      id: '1',
      name: 'Cuisine Wat Damnak',
      description: 'Award-winning Cambodian fine dining by Chef Joannès Rivière. Seasonal tasting menus showcasing the best of Khmer cuisine with modern techniques.',
      address: 'Wat Damnak, Siem Reap 17252, Cambodia',
      latitude: 13.3582,
      longitude: 103.8584,
      rating: 4.8,
      reviewCount: 1800,
      priceRange: r'$$$',
      cuisineTypes: ['Khmer', 'Fine Dining', 'Tasting Menu', 'Modern'],
      images: [
        'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
        'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=800',
      ],
      amenities: ['Vegetarian Options', 'Vegan Options', 'Wine Pairing', 'Private Dining', 'Chef\'s Table', 'Reservation Required'],
      openingHours: {
        'monday': 'Closed',
        'tuesday': '18:30-22:00',
        'wednesday': '18:30-22:00',
        'thursday': '18:30-22:00',
        'friday': '18:30-22:00',
        'saturday': '18:30-22:00',
        'sunday': '18:30-22:00',
      },
      phoneNumber: '+855 63 766 555',
      email: 'reservations@cuisinewatdamnak.com',
      website: 'https://www.cuisinewatdamnak.com',
      menuItems: [
        MenuItem(id: '1', name: 'Tasting Menu', description: '8-course seasonal tasting menu', price: 65, isPopular: true, tags: ['Chef\'s Choice']),
        MenuItem(id: '2', name: 'Vegetarian Tasting', description: 'Plant-based seasonal menu', price: 55, tags: ['Vegetarian', 'Vegan']),
        MenuItem(id: '3', name: 'Wine Pairing', description: 'Sommelier selected wines', price: 45, tags: ['Alcohol']),
      ],
      isVegetarianFriendly: true,
      hasWifi: true,
      offersTakeout: false,
    ),
    Restaurant(
      id: '2',
      name: 'Malobee',
      description: 'Beloved local spot serving authentic Khmer street food in a clean, modern setting. Famous for their fish amok and lok lak.',
      address: 'Sivutha Blvd, Siem Reap 17252, Cambodia',
      latitude: 13.3601,
      longitude: 103.8598,
      rating: 4.6,
      reviewCount: 3200,
      priceRange: r'$',
      cuisineTypes: ['Khmer', 'Street Food', 'Casual', 'Local'],
      images: [
        'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800',
        'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800',
      ],
      amenities: ['Vegetarian Options', 'Takeout', 'Outdoor Seating', 'Quick Service', 'Family Friendly'],
      openingHours: {
        'monday': '11:00-21:00',
        'tuesday': '11:00-21:00',
        'wednesday': '11:00-21:00',
        'thursday': '11:00-21:00',
        'friday': '11:00-21:00',
        'saturday': '11:00-21:00',
        'sunday': '11:00-21:00',
      },
      phoneNumber: '+855 92 555 666',
      menuItems: [
        MenuItem(id: '4', name: 'Fish Amok', description: 'Traditional Khmer fish curry steamed in banana leaf', price: 12, isPopular: true, tags: ['Signature', 'Gluten-Free']),
        MenuItem(id: '5', name: 'Beef Lok Lak', description: 'Stir-fried beef with Kampot pepper sauce', price: 10, isPopular: true, tags: ['Signature']),
        MenuItem(id: '6', name: 'Khmer Red Curry', description: 'Chicken curry with vegetables', price: 9, tags: ['Spicy']),
        MenuItem(id: '7', name: 'Green Mango Salad', description: 'Fresh salad with herbs and fish sauce', price: 6, tags: ['Vegetarian', 'Healthy']),
        MenuItem(id: '8', name: 'Fried Rice', description: 'Khmer-style fried rice with egg', price: 5, tags: ['Vegetarian Option']),
      ],
      isVegetarianFriendly: true,
      offersTakeout: true,
      hasWifi: true,
    ),
    Restaurant(
      id: '3',
      name: 'Malis Restaurant',
      description: 'Elegant Khmer fine dining by Chef Luu Meng, featuring forgotten royal recipes and seasonal ingredients in a beautiful garden setting.',
      address: 'Norodom Blvd, Phnom Penh 12301, Cambodia',
      latitude: 11.5564,
      longitude: 104.9282,
      rating: 4.7,
      reviewCount: 2400,
      priceRange: r'$$$',
      cuisineTypes: ['Khmer', 'Fine Dining', 'Royal Cuisine', 'Traditional'],
      images: [
        'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=800',
        'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
      ],
      amenities: ['Vegetarian Options', 'Private Dining', 'Wine Pairing', 'Garden Seating', 'Live Music', 'Valet Parking'],
      openingHours: {
        'monday': '11:30-14:30, 18:00-22:00',
        'tuesday': '11:30-14:30, 18:00-22:00',
        'wednesday': '11:30-14:30, 18:00-22:00',
        'thursday': '11:30-14:30, 18:00-22:00',
        'friday': '11:30-14:30, 18:00-22:00',
        'saturday': '11:30-14:30, 18:00-22:00',
        'sunday': '11:30-14:30, 18:00-22:00',
      },
      phoneNumber: '+855 23 220 444',
      email: 'info@malisrestaurant.com',
      website: 'https://www.malisrestaurant.com',
      menuItems: [
        MenuItem(id: '9', name: 'Royal Tasting Menu', description: '7-course royal Khmer cuisine', price: 58, isPopular: true, tags: ['Chef\'s Choice']),
        MenuItem(id: '10', name: 'Coconut Crab Curry', description: 'Fresh crab in coconut curry', price: 28, tags: ['Signature', 'Seafood']),
        MenuItem(id: '11', name: 'Banana Blossom Salad', description: 'Traditional salad with herbs', price: 12, tags: ['Vegetarian', 'Healthy']),
      ],
      isVegetarianFriendly: true,
      hasWifi: true,
      hasParking: true,
    ),
    Restaurant(
      id: '4',
      name: 'Friends the Restaurant',
      description: 'Social enterprise restaurant training disadvantaged youth. Creative Khmer fusion tapas in a vibrant atmosphere.',
      address: 'Street 13, Phnom Penh 12204, Cambodia',
      latitude: 11.5686,
      longitude: 104.9318,
      rating: 4.5,
      reviewCount: 4100,
      priceRange: r'$$',
      cuisineTypes: ['Khmer Fusion', 'Tapas', 'Social Enterprise', 'Creative'],
      images: [
        'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800',
        'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800',
      ],
      amenities: ['Vegetarian Options', 'Vegan Options', 'Group Friendly', 'Outdoor Seating', 'Supports Youth Training'],
      openingHours: {
        'monday': '11:30-22:00',
        'tuesday': '11:30-22:00',
        'wednesday': '11:30-22:00',
        'thursday': '11:30-22:00',
        'friday': '11:30-22:00',
        'saturday': '11:30-22:00',
        'sunday': 'Closed',
      },
      phoneNumber: '+855 23 220 930',
      email: 'phnompenh@friends-international.org',
      website: 'https://www.friends-international.org',
      menuItems: [
        MenuItem(id: '12', name: 'Tapas Platter', description: 'Selection of 6 creative tapas', price: 18, isPopular: true, tags: ['Sharing']),
        MenuItem(id: '13', name: 'Fish Amok Spring Rolls', description: 'Modern twist on classic', price: 8, tags: ['Creative']),
        MenuItem(id: '14', name: 'Insect Tasting', description: 'Cricket, silk worm, ant eggs', price: 12, tags: ['Adventurous', 'Local']),
      ],
      isVegetarianFriendly: true,
      isHalal: false,
      hasWifi: true,
    ),
    Restaurant(
      id: '5',
      name: 'The Little Red Fox Espresso',
      description: 'Popular Australian-style cafe serving excellent coffee, healthy brunch, and light meals in a relaxed setting.',
      address: 'Street 178, Phnom Penh 12204, Cambodia',
      latitude: 11.5564,
      longitude: 104.9282,
      rating: 4.6,
      reviewCount: 2800,
      priceRange: r'$$',
      cuisineTypes: ['Cafe', 'Brunch', 'Western', 'Healthy', 'Coffee'],
      images: [
        'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=800',
        'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=800',
      ],
      amenities: ['Vegetarian Options', 'Vegan Options', 'Gluten-Free', 'Free WiFi', 'Outdoor Seating', 'Pet Friendly', 'Takeout'],
      openingHours: {
        'monday': '7:00-16:00',
        'tuesday': '7:00-16:00',
        'wednesday': '7:00-16:00',
        'thursday': '7:00-16:00',
        'friday': '7:00-16:00',
        'saturday': '7:30-16:00',
        'sunday': '7:30-16:00',
      },
      phoneNumber: '+855 23 220 123',
      website: 'https://www.littleredfox.com',
      menuItems: [
        MenuItem(id: '15', name: 'Acai Bowl', description: 'Acai, granola, fresh fruits, coconut', price: 9, isPopular: true, tags: ['Healthy', 'Vegetarian', 'Vegan']),
        MenuItem(id: '16', name: 'Smashed Avo Toast', description: 'Sourdough, avocado, feta, dukkah', price: 8, tags: ['Vegetarian', 'Brunch']),
        MenuItem(id: '17', name: 'Big Breakfast', description: 'Eggs, bacon, sausage, toast, beans', price: 12, tags: ['Hearty']),
        MenuItem(id: '18', name: 'Specialty Coffee', description: 'Single origin, various brew methods', price: 4, tags: ['Coffee']),
      ],
      isVegetarianFriendly: true,
      isHalal: false,
      hasWifi: true,
      offersTakeout: true,
    ),
    Restaurant(
      id: '6',
      name: 'Genevieve\'s Restaurant',
      description: 'Romantic French-Khmer fusion in a colonial house. Known for creative cocktails and intimate atmosphere.',
      address: 'Street 178, Phnom Penh 12204, Cambodia',
      latitude: 11.5564,
      longitude: 104.9282,
      rating: 4.4,
      reviewCount: 1500,
      priceRange: r'$$$',
      cuisineTypes: ['French-Khmer Fusion', 'Fine Dining', 'Romantic', 'Cocktails'],
      images: [
        'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=800',
      ],
      amenities: ['Vegetarian Options', 'Wine List', 'Cocktail Bar', 'Private Dining', 'Garden Seating', 'Live Jazz'],
      openingHours: {
        'monday': '18:00-22:30',
        'tuesday': '18:00-22:30',
        'wednesday': '18:00-22:30',
        'thursday': '18:00-22:30',
        'friday': '18:00-23:00',
        'saturday': '18:00-23:00',
        'sunday': 'Closed',
      },
      phoneNumber: '+855 23 220 999',
      menuItems: [
        MenuItem(id: '19', name: 'Tasting Menu', description: '6-course fusion menu', price: 55, isPopular: true),
        MenuItem(id: '20', name: 'Duck Confit', description: 'Khmer spices, pickled vegetables', price: 28, tags: ['Signature']),
        MenuItem(id: '21', name: 'Signature Cocktails', description: 'Creative Khmer-inspired cocktails', price: 12, tags: ['Alcohol']),
      ],
      hasWifi: true,
      hasParking: true,
    ),
  ];

  /// Get all restaurants with optional filters
  static Future<List<Restaurant>> getRestaurants({RestaurantSearchFilters? filters}) async {
    // TODO: Replace with real API call
    // final queryParams = filters?.toQueryParams() ?? {};
    // final response = await ApiClient.get(ApiConstants.restaurantsEndpoint, queryParameters: queryParams);
    // return (response as List).map((e) => Restaurant.fromJson(e)).toList();
    
    await Future.delayed(const Duration(milliseconds: 600));
    
    var restaurants = List<Restaurant>.from(_mockRestaurants);
    
    if (filters != null) {
      if (filters.cuisineType != null) {
        restaurants = restaurants.where((r) => r.cuisineTypes.contains(filters.cuisineType!)).toList();
      }
      if (filters.priceRange != null) {
        restaurants = restaurants.where((r) => r.priceRange == filters.priceRange).toList();
      }
      if (filters.minRating != null) {
        restaurants = restaurants.where((r) => r.rating >= filters.minRating!).toList();
      }
      if (filters.vegetarianFriendly == true) {
        restaurants = restaurants.where((r) => r.isVegetarianFriendly).toList();
      }
      if (filters.halal == true) {
        restaurants = restaurants.where((r) => r.isHalal).toList();
      }
      if (filters.hasWifi == true) {
        restaurants = restaurants.where((r) => r.hasWifi).toList();
      }
      if (filters.hasParking == true) {
        restaurants = restaurants.where((r) => r.hasParking).toList();
      }
      if (filters.offersDelivery == true) {
        restaurants = restaurants.where((r) => r.offersDelivery).toList();
      }
      
      switch (filters.sortBy) {
        case 'rating':
          restaurants.sort((a, b) => b.rating.compareTo(a.rating));
          break;
        case 'distance':
          if (filters.latitude != null && filters.longitude != null) {
            restaurants.sort((a, b) => a.distance.compareTo(b.distance));
          }
          break;
        case 'price':
          final priceOrder = {r'$': 1, r'$$': 2, r'$$$': 3, r'$$$$': 4};
          restaurants.sort((a, b) => (priceOrder[a.priceRange] ?? 0).compareTo(priceOrder[b.priceRange] ?? 0));
          break;
      }
    }
    
    return restaurants;
  }

  /// Get restaurant details by ID
  static Future<Restaurant?> getRestaurantDetails(String restaurantId) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.get('${ApiConstants.restaurantsEndpoint}/$restaurantId');
    // return Restaurant.fromJson(response);
    
    await Future.delayed(const Duration(milliseconds: 300));
    
    try {
      return _mockRestaurants.firstWhere((r) => r.id == restaurantId);
    } catch (_) {
      return null;
    }
  }

  /// Search restaurants
  static Future<List<Restaurant>> searchRestaurants(String query) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.get('${ApiConstants.restaurantsEndpoint}/search', queryParameters: {'q': query});
    // return (response as List).map((e) => Restaurant.fromJson(e)).toList();
    
    await Future.delayed(const Duration(milliseconds: 300));
    
    final lowerQuery = query.toLowerCase();
    return _mockRestaurants.where((r) => 
      r.name.toLowerCase().contains(lowerQuery) ||
      r.cuisineTypes.any((c) => c.toLowerCase().contains(lowerQuery)) ||
      r.address.toLowerCase().contains(lowerQuery) ||
      r.description.toLowerCase().contains(lowerQuery)
    ).toList();
  }

  /// Toggle favorite
  static Future<Restaurant> toggleFavorite(String restaurantId, bool isFavorite) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.post('${ApiConstants.restaurantsEndpoint}/$restaurantId/favorite', data: {'is_favorite': isFavorite});
    // return Restaurant.fromJson(response);
    
    await Future.delayed(const Duration(milliseconds: 200));
    
    final restaurant = _mockRestaurants.firstWhere((r) => r.id == restaurantId);
    return restaurant;
  }

  /// Get nearby restaurants
  static Future<List<Restaurant>> getNearbyRestaurants({
    required double latitude,
    required double longitude,
    double radiusKm = 5,
  }) async {
    // TODO: Replace with real API call
    await Future.delayed(const Duration(milliseconds: 500));
    
    return _mockRestaurants.where((r) => 
      _calculateDistance(latitude, longitude, r.latitude, r.longitude) <= radiusKm
    ).toList();
  }

  static double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const earthRadius = 6371.0;
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a = (dLat / 2).sin() * (dLat / 2).sin() + _degToRad(lat1).cos() * _degToRad(lat2).cos() * (dLon / 2).sin() * (dLon / 2).sin();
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