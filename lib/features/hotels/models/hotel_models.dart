class Hotel {
  final String id;
  final String name;
  final String description;
  final String address;
  final double latitude;
  final double longitude;
  final double rating;
  final int reviewCount;
  final double pricePerNight;
  final String currency;
  final List<String> images;
  final List<String> amenities;
  final List<RoomType> roomTypes;
  final String? phoneNumber;
  final String? email;
  final String? website;
  final Map<String, String> policies;
  final bool isFavorite;
  final double distance;

  Hotel({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.reviewCount,
    required this.pricePerNight,
    this.currency = 'USD',
    this.images = const [],
    this.amenities = const [],
    this.roomTypes = const [],
    this.phoneNumber,
    this.email,
    this.website,
    this.policies = const {},
    this.isFavorite = false,
    this.distance = 0.0,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      address: json['address'] as String? ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['review_count'] as int? ?? 0,
      pricePerNight: (json['price_per_night'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] as String? ?? 'USD',
      images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      amenities: (json['amenities'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      roomTypes: (json['room_types'] as List<dynamic>?)
          ?.map((e) => RoomType.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      phoneNumber: json['phone_number'] as String?,
      email: json['email'] as String?,
      website: json['website'] as String?,
      policies: (json['policies'] as Map<String, dynamic>?)?.map(
        (k, v) => MapEntry(k, v as String),
      ) ?? {},
      isFavorite: json['is_favorite'] as bool? ?? false,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'rating': rating,
      'review_count': reviewCount,
      'price_per_night': pricePerNight,
      'currency': currency,
      'images': images,
      'amenities': amenities,
      'room_types': roomTypes.map((e) => e.toJson()).toList(),
      'phone_number': phoneNumber,
      'email': email,
      'website': website,
      'policies': policies,
      'is_favorite': isFavorite,
      'distance': distance,
    };
  }
}

class RoomType {
  final String id;
  final String name;
  final String description;
  final double pricePerNight;
  final int maxOccupancy;
  final List<String> amenities;
  final int availableCount;

  RoomType({
    required this.id,
    required this.name,
    required this.description,
    required this.pricePerNight,
    required this.maxOccupancy,
    this.amenities = const [],
    this.availableCount = 0,
  });

  factory RoomType.fromJson(Map<String, dynamic> json) {
    return RoomType(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      pricePerNight: (json['price_per_night'] as num).toDouble(),
      maxOccupancy: json['max_occupancy'] as int,
      amenities: (json['amenities'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      availableCount: json['available_count'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price_per_night': pricePerNight,
      'max_occupancy': maxOccupancy,
      'amenities': amenities,
      'available_count': availableCount,
    };
  }
}

class HotelSearchFilters {
  final double? minPrice;
  final double? maxPrice;
  final double? minRating;
  final List<String> amenities;
  final String? sortBy; // price_asc, price_desc, rating, distance
  final double? latitude;
  final double? longitude;
  final double? radiusKm;

  HotelSearchFilters({
    this.minPrice,
    this.maxPrice,
    this.minRating,
    this.amenities = const [],
    this.sortBy,
    this.latitude,
    this.longitude,
    this.radiusKm,
  });

  Map<String, dynamic> toQueryParams() {
    final params = <String, dynamic>{};
    if (minPrice != null) params['min_price'] = minPrice;
    if (maxPrice != null) params['max_price'] = maxPrice;
    if (minRating != null) params['min_rating'] = minRating;
    if (amenities.isNotEmpty) params['amenities'] = amenities.join(',');
    if (sortBy != null) params['sort_by'] = sortBy;
    if (latitude != null) params['latitude'] = latitude;
    if (longitude != null) params['longitude'] = longitude;
    if (radiusKm != null) params['radius_km'] = radiusKm;
    return params;
  }
}