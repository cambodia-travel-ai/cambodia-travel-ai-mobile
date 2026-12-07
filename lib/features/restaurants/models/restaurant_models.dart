class Restaurant {
  final String id;
  final String name;
  final String description;
  final String address;
  final double latitude;
  final double longitude;
  final double rating;
  final int reviewCount;
  final String priceRange; // $, $$, $$$, $$$$
  final List<String> cuisineTypes;
  final List<String> images;
  final List<String> amenities;
  final Map<String, String> openingHours;
  final String? phoneNumber;
  final String? email;
  final String? website;
  final List<MenuItem> menuItems;
  final bool isFavorite;
  final double distance;
  final bool offersDelivery;
  final bool offersTakeout;
  final bool hasWifi;
  final bool hasParking;
  final bool isVegetarianFriendly;
  final bool isHalal;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.reviewCount,
    required this.priceRange,
    this.cuisineTypes = const [],
    this.images = const [],
    this.amenities = const [],
    this.openingHours = const {},
    this.phoneNumber,
    this.email,
    this.website,
    this.menuItems = const [],
    this.isFavorite = false,
    this.distance = 0.0,
    this.offersDelivery = false,
    this.offersTakeout = false,
    this.hasWifi = false,
    this.hasParking = false,
    this.isVegetarianFriendly = false,
    this.isHalal = false,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      address: json['address'] as String? ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['review_count'] as int? ?? 0,
      priceRange: json['price_range'] as String? ?? '\$',
      cuisineTypes: (json['cuisine_types'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      amenities: (json['amenities'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      openingHours: (json['opening_hours'] as Map<String, dynamic>?)?.map(
        (k, v) => MapEntry(k, v as String),
      ) ?? {},
      phoneNumber: json['phone_number'] as String?,
      email: json['email'] as String?,
      website: json['website'] as String?,
      menuItems: (json['menu_items'] as List<dynamic>?)
          ?.map((e) => MenuItem.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      isFavorite: json['is_favorite'] as bool? ?? false,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      offersDelivery: json['offers_delivery'] as bool? ?? false,
      offersTakeout: json['offers_takeout'] as bool? ?? false,
      hasWifi: json['has_wifi'] as bool? ?? false,
      hasParking: json['has_parking'] as bool? ?? false,
      isVegetarianFriendly: json['is_vegetarian_friendly'] as bool? ?? false,
      isHalal: json['is_halal'] as bool? ?? false,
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
      'price_range': priceRange,
      'cuisine_types': cuisineTypes,
      'images': images,
      'amenities': amenities,
      'opening_hours': openingHours,
      'phone_number': phoneNumber,
      'email': email,
      'website': website,
      'menu_items': menuItems.map((e) => e.toJson()).toList(),
      'is_favorite': isFavorite,
      'distance': distance,
      'offers_delivery': offersDelivery,
      'offers_takeout': offersTakeout,
      'has_wifi': hasWifi,
      'has_parking': hasParking,
      'is_vegetarian_friendly': isVegetarianFriendly,
      'is_halal': isHalal,
    };
  }

  bool get isOpenNow {
    final now = DateTime.now();
    final dayName = ['sunday', 'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday'][now.weekday % 7];
    final hours = openingHours[dayName];
    if (hours == null || hours.isEmpty || hours.toLowerCase() == 'closed') return false;
    
    try {
      final parts = hours.split('-');
      if (parts.length != 2) return true;
      final openTime = _parseTime(parts[0].trim());
      final closeTime = _parseTime(parts[1].trim());
      final currentMinutes = now.hour * 60 + now.minute;
      return currentMinutes >= openTime && currentMinutes <= closeTime;
    } catch (_) {
      return true;
    }
  }

  int _parseTime(String time) {
    final parts = time.split(':');
    final hour = int.parse(parts[0]);
    final minute = parts.length > 1 ? int.parse(parts[1]) : 0;
    return hour * 60 + minute;
  }

  String get openStatusText {
    if (isOpenNow) {
      return 'Open now';
    }
    return 'Closed';
  }
}

class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String currency;
  final String? imageUrl;
  final List<String> tags; // vegetarian, vegan, gluten-free, spicy, etc.
  final bool isPopular;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.currency = 'USD',
    this.imageUrl,
    this.tags = const [],
    this.isPopular = false,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      imageUrl: json['image_url'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      isPopular: json['is_popular'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'currency': currency,
      'image_url': imageUrl,
      'tags': tags,
      'is_popular': isPopular,
    };
  }
}

class RestaurantSearchFilters {
  final String? cuisineType;
  final String? priceRange;
  final double? minRating;
  final bool? vegetarianFriendly;
  final bool? halal;
  final bool? hasWifi;
  final bool? hasParking;
  final bool? offersDelivery;
  final String? sortBy; // rating, distance, price
  final double? latitude;
  final double? longitude;
  final double? radiusKm;

  RestaurantSearchFilters({
    this.cuisineType,
    this.priceRange,
    this.minRating,
    this.vegetarianFriendly,
    this.halal,
    this.hasWifi,
    this.hasParking,
    this.offersDelivery,
    this.sortBy,
    this.latitude,
    this.longitude,
    this.radiusKm,
  });

  Map<String, dynamic> toQueryParams() {
    final params = <String, dynamic>{};
    if (cuisineType != null) params['cuisine_type'] = cuisineType;
    if (priceRange != null) params['price_range'] = priceRange;
    if (minRating != null) params['min_rating'] = minRating;
    if (vegetarianFriendly != null) params['vegetarian_friendly'] = vegetarianFriendly;
    if (halal != null) params['halal'] = halal;
    if (hasWifi != null) params['has_wifi'] = hasWifi;
    if (hasParking != null) params['has_parking'] = hasParking;
    if (offersDelivery != null) params['offers_delivery'] = offersDelivery;
    if (sortBy != null) params['sort_by'] = sortBy;
    if (latitude != null) params['latitude'] = latitude;
    if (longitude != null) params['longitude'] = longitude;
    if (radiusKm != null) params['radius_km'] = radiusKm;
    return params;
  }
}