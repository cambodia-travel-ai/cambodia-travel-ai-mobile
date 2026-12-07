import 'dart:math' as math;
import 'package:cambodia_travel_ai_mobile/features/hotels/models/hotel_models.dart';

class HotelsApiService {
  // Mock data for development
  static final List<Hotel> _mockHotels = [
    Hotel(
      id: '1',
      name: 'Park Hyatt Siem Reap',
      description: 'Luxury resort set amidst lush gardens, just minutes from Angkor Wat. Features elegant rooms, world-class spa, and multiple dining options.',
      address: 'National Road 6, Khum Svay Dangkum, Siem Reap 17252, Cambodia',
      latitude: 13.3617,
      longitude: 103.8606,
      rating: 4.9,
      reviewCount: 2100,
      pricePerNight: 450,
      currency: 'USD',
      images: [
        'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
        'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800',
      ],
      amenities: ['Outdoor Pool', 'Spa & Wellness', 'Fine Dining', 'Concierge', 'Free WiFi', 'Airport Shuttle', 'Fitness Center', 'Babysitting'],
      roomTypes: [
        RoomType(id: '1', name: 'Garden View Room', description: 'Spacious room with garden views', pricePerNight: 450, maxOccupancy: 2, amenities: ['King Bed', 'Bathtub', 'Rain Shower', 'Minibar'], availableCount: 5),
        RoomType(id: '2', name: 'Pool View Suite', description: 'Luxury suite with private balcony overlooking pool', pricePerNight: 750, maxOccupancy: 3, amenities: ['King Bed', 'Separate Living Area', 'Bathtub', 'Rain Shower', 'Minibar', 'Butler Service'], availableCount: 3),
        RoomType(id: '3', name: 'Park Suite', description: 'Premium suite with park views and separate living room', pricePerNight: 1200, maxOccupancy: 4, amenities: ['King Bed', 'Large Living Room', 'Dining Area', 'Bathtub', 'Rain Shower', 'Butler Service', 'Private Balcony'], availableCount: 2),
      ],
      phoneNumber: '+855 63 760 123',
      email: 'siemreap@parkhyatt.com',
      website: 'https://www.hyatt.com',
      policies: {'check_in': '15:00', 'check_out': '12:00', 'cancellation': 'Free cancellation 48 hours before arrival'},
    ),
    Hotel(
      id: '2',
      name: 'Raffles Hotel Le Royal',
      description: 'Iconic luxury hotel in Phnom Penh since 1929, blending Khmer and French colonial architecture with modern luxury.',
      address: '92 Rukhak Vithei Daun Penh, Phnom Penh 12202, Cambodia',
      latitude: 11.5621,
      longitude: 104.9282,
      rating: 4.8,
      reviewCount: 3400,
      pricePerNight: 520,
      currency: 'USD',
      images: [
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
        'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
      ],
      amenities: ['Outdoor Pool', 'Spa', 'Fine Dining', 'Butler Service', 'Free WiFi', 'Fitness Center', 'Business Center', 'Laundry'],
      roomTypes: [
        RoomType(id: '4', name: 'Superior Room', description: 'Elegant room with classic decor', pricePerNight: 520, maxOccupancy: 2, amenities: ['King/Twin Beds', 'Marble Bathroom', 'Minibar'], availableCount: 10),
        RoomType(id: '5', name: 'Landmark Suite', description: 'Historic suite with separate living area', pricePerNight: 1200, maxOccupancy: 3, amenities: ['King Bed', 'Living Room', 'Dining Area', 'Butler Service'], availableCount: 4),
      ],
      phoneNumber: '+855 23 981 888',
      email: 'leroyal@raffles.com',
      website: 'https://www.raffles.com',
      policies: {'check_in': '14:00', 'check_out': '12:00', 'cancellation': 'Free cancellation 24 hours before arrival'},
    ),
    Hotel(
      id: '3',
      name: 'Shinta Mani Angkor',
      description: 'Boutique luxury hotel with contemporary Khmer design, social enterprise supporting local communities.',
      address: 'Krousan Road, Siem Reap 17252, Cambodia',
      latitude: 13.3582,
      longitude: 103.8584,
      rating: 4.9,
      reviewCount: 1800,
      pricePerNight: 380,
      currency: 'USD',
      images: [
        'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800',
        'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
      ],
      amenities: ['Pool', 'Spa', 'Restaurant', 'Free WiFi', 'Airport Transfer', 'Bicycle Rental', 'Cooking Classes'],
      roomTypes: [
        RoomType(id: '6', name: 'Garden Suite', description: 'Private garden terrace', pricePerNight: 380, maxOccupancy: 2, amenities: ['King Bed', 'Outdoor Shower', 'Private Terrace'], availableCount: 8),
        RoomType(id: '7', name: 'Pool Villa', description: 'Private plunge pool', pricePerNight: 680, maxOccupancy: 3, amenities: ['King Bed', 'Private Pool', 'Outdoor Sala', 'Butler Service'], availableCount: 4),
      ],
      phoneNumber: '+855 63 766 777',
      email: 'angkor@shintamani.com',
      website: 'https://www.shintamani.com',
      policies: {'check_in': '14:00', 'check_out': '11:00', 'cancellation': 'Free cancellation 72 hours before arrival'},
    ),
    Hotel(
      id: '4',
      name: 'Amansara',
      description: 'Ultra-luxury resort adjacent to Angkor Wat, former royal guest villa transformed into exclusive retreat.',
      address: 'Angkor Wat Road, Siem Reap 17252, Cambodia',
      latitude: 13.4125,
      longitude: 103.8670,
      rating: 4.9,
      reviewCount: 950,
      pricePerNight: 1800,
      currency: 'USD',
      images: [
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
      ],
      amenities: ['Private Pool', 'Spa', 'Fine Dining', 'Butler Service', 'Free WiFi', 'Temple Access', 'Cultural Tours'],
      roomTypes: [
        RoomType(id: '8', name: 'Suite', description: 'Spacious suite with courtyard', pricePerNight: 1800, maxOccupancy: 2, amenities: ['King Bed', 'Private Courtyard', 'Butler', 'Temple Passes'], availableCount: 3),
        RoomType(id: '9', name: 'Pool Pavilion', description: 'Private 12m pool', pricePerNight: 3200, maxOccupancy: 4, amenities: ['King Bed', 'Private Pool', 'Pavilion', '24hr Butler'], availableCount: 1),
      ],
      phoneNumber: '+855 63 760 333',
      email: 'amansara@aman.com',
      website: 'https://www.aman.com',
      policies: {'check_in': '14:00', 'check_out': '12:00', 'cancellation': 'Non-refundable'},
    ),
    Hotel(
      id: '5',
      name: 'Sofitel Phnom Penh Phokeethra',
      description: 'French luxury hotel on the banks of the Mekong River with stunning views and exceptional service.',
      address: '26 Old August Site Sothearos Blvd, Phnom Penh 12204, Cambodia',
      latitude: 11.5564,
      longitude: 104.9282,
      rating: 4.7,
      reviewCount: 2800,
      pricePerNight: 280,
      currency: 'USD',
      images: [
        'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
        'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800',
      ],
      amenities: ['Outdoor Pool', 'Spa', 'Multiple Restaurants', 'Free WiFi', 'Fitness Center', 'River Views', 'Meeting Rooms'],
      roomTypes: [
        RoomType(id: '10', name: 'Luxury Room', description: 'Mekong River or city views', pricePerNight: 280, maxOccupancy: 2, amenities: ['King Bed', 'River View', 'Marble Bathroom'], availableCount: 15),
        RoomType(id: '11', name: 'Junior Suite', description: 'Separate living area with river views', pricePerNight: 420, maxOccupancy: 3, amenities: ['King Bed', 'Living Area', 'River View', 'Butler Service'], availableCount: 5),
      ],
      phoneNumber: '+855 23 999 200',
      email: 'H5908@sofitel.com',
      website: 'https://www.sofitel.com',
      policies: {'check_in': '14:00', 'check_out': '12:00', 'cancellation': 'Free cancellation 24 hours before arrival'},
    ),
  ];

  /// Get all hotels with optional filters
  static Future<List<Hotel>> getHotels({HotelSearchFilters? filters}) async {
    // TODO: Replace with real API call
    // final queryParams = filters?.toQueryParams() ?? {};
    // final response = await ApiClient.get(ApiConstants.hotelsEndpoint, queryParameters: queryParams);
    // return (response as List).map((e) => Hotel.fromJson(e)).toList();
    
    await Future.delayed(const Duration(milliseconds: 600));
    
    var hotels = List<Hotel>.from(_mockHotels);
    
    if (filters != null) {
      if (filters.minPrice != null) {
        hotels = hotels.where((h) => h.pricePerNight >= filters.minPrice!).toList();
      }
      if (filters.maxPrice != null) {
        hotels = hotels.where((h) => h.pricePerNight <= filters.maxPrice!).toList();
      }
      if (filters.minRating != null) {
        hotels = hotels.where((h) => h.rating >= filters.minRating!).toList();
      }
      if (filters.amenities.isNotEmpty) {
        hotels = hotels.where((h) => filters.amenities.every((a) => h.amenities.contains(a))).toList();
      }
      
      // Sort
      switch (filters.sortBy) {
        case 'price_asc':
          hotels.sort((a, b) => a.pricePerNight.compareTo(b.pricePerNight));
          break;
        case 'price_desc':
          hotels.sort((a, b) => b.pricePerNight.compareTo(a.pricePerNight));
          break;
        case 'rating':
          hotels.sort((a, b) => b.rating.compareTo(a.rating));
          break;
        case 'distance':
          if (filters.latitude != null && filters.longitude != null) {
            hotels.sort((a, b) => a.distance.compareTo(b.distance));
          }
          break;
      }
    }
    
    return hotels;
  }

  /// Get hotel details by ID
  static Future<Hotel?> getHotelDetails(String hotelId) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.get('${ApiConstants.hotelsEndpoint}/$hotelId');
    // return Hotel.fromJson(response);
    
    await Future.delayed(const Duration(milliseconds: 300));
    
    try {
      return _mockHotels.firstWhere((h) => h.id == hotelId);
    } catch (_) {
      return null;
    }
  }

  /// Search hotels
  static Future<List<Hotel>> searchHotels(String query) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.get('${ApiConstants.hotelsEndpoint}/search', queryParameters: {'q': query});
    // return (response as List).map((e) => Hotel.fromJson(e)).toList();
    
    await Future.delayed(const Duration(milliseconds: 300));
    
    final lowerQuery = query.toLowerCase();
    return _mockHotels.where((h) => 
      h.name.toLowerCase().contains(lowerQuery) ||
      h.address.toLowerCase().contains(lowerQuery) ||
      h.description.toLowerCase().contains(lowerQuery)
    ).toList();
  }

  /// Toggle favorite
  static Future<Hotel> toggleFavorite(String hotelId, bool isFavorite) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.post('${ApiConstants.hotelsEndpoint}/$hotelId/favorite', data: {'is_favorite': isFavorite});
    // return Hotel.fromJson(response);
    
    await Future.delayed(const Duration(milliseconds: 200));
    
    final hotel = _mockHotels.firstWhere((h) => h.id == hotelId);
    // Note: Hotel doesn't have copyWith, would need to add
    return hotel;
  }

  /// Get nearby hotels
  static Future<List<Hotel>> getNearbyHotels({
    required double latitude,
    required double longitude,
    double radiusKm = 10,
  }) async {
    // TODO: Replace with real API call
    await Future.delayed(const Duration(milliseconds: 500));
    
    return _mockHotels.where((h) => _calculateDistance(latitude, longitude, h.latitude, h.longitude) <= radiusKm).toList();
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