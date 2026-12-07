import 'package:flutter/material.dart';

enum PlaceCategory {
  touristAttractions,
  hotels,
  restaurants,
  temples,
  museums,
  shopping,
}

extension PlaceCategoryExtension on PlaceCategory {
  String get displayName {
    switch (this) {
      case PlaceCategory.touristAttractions:
        return 'Tourist Attractions';
      case PlaceCategory.hotels:
        return 'Hotels';
      case PlaceCategory.restaurants:
        return 'Restaurants';
      case PlaceCategory.temples:
        return 'Temples';
      case PlaceCategory.museums:
        return 'Museums';
      case PlaceCategory.shopping:
        return 'Shopping';
    }
  }

  String get icon {
    switch (this) {
      case PlaceCategory.touristAttractions:
        return '🏛️';
      case PlaceCategory.hotels:
        return '🏨';
      case PlaceCategory.restaurants:
        return '🍽️';
      case PlaceCategory.temples:
        return '⛩️';
      case PlaceCategory.museums:
        return '🏛️';
      case PlaceCategory.shopping:
        return '🛍️';
    }
  }

  IconData get iconData {
    switch (this) {
      case PlaceCategory.touristAttractions:
        return Icons.place;
      case PlaceCategory.hotels:
        return Icons.hotel;
      case PlaceCategory.restaurants:
        return Icons.restaurant;
      case PlaceCategory.temples:
        return Icons.temple_buddhist;
      case PlaceCategory.museums:
        return Icons.museum;
      case PlaceCategory.shopping:
        return Icons.shopping_bag;
    }
  }

  String get apiValue {
    switch (this) {
      case PlaceCategory.touristAttractions:
        return 'tourist_attractions';
      case PlaceCategory.hotels:
        return 'hotels';
      case PlaceCategory.restaurants:
        return 'restaurants';
      case PlaceCategory.temples:
        return 'temples';
      case PlaceCategory.museums:
        return 'museums';
      case PlaceCategory.shopping:
        return 'shopping';
    }
  }

  static PlaceCategory fromString(String value) {
    switch (value.toLowerCase()) {
      case 'tourist_attractions':
        return PlaceCategory.touristAttractions;
      case 'hotels':
        return PlaceCategory.hotels;
      case 'restaurants':
        return PlaceCategory.restaurants;
      case 'temples':
        return PlaceCategory.temples;
      case 'museums':
        return PlaceCategory.museums;
      case 'shopping':
        return PlaceCategory.shopping;
      default:
        return PlaceCategory.touristAttractions;
    }
  }
}

// Helper to call fromString on the enum
PlaceCategory placeCategoryFromString(String value) => PlaceCategoryExtension.fromString(value);

class Place {
  final String id;
  final String name;
  final String description;
  final String address;
  final double latitude;
  final double longitude;
  final PlaceCategory category;
  final double rating;
  final int reviewCount;
  final String? imageUrl;
  final List<String> images;
  final String? phoneNumber;
  final String? website;
  final Map<String, String> openingHours;
  final double? priceLevel;
  final List<String> amenities;
  final bool isFavorite;
  final double distance;

  Place({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.category,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.imageUrl,
    this.images = const [],
    this.phoneNumber,
    this.website,
    this.openingHours = const {},
    this.priceLevel,
    this.amenities = const [],
    this.isFavorite = false,
    this.distance = 0.0,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      address: json['address'] as String? ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      category: placeCategoryFromString(json['category'] as String? ?? 'tourist_attractions'),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['review_count'] as int? ?? 0,
      imageUrl: json['image_url'] as String?,
      images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      phoneNumber: json['phone_number'] as String?,
      website: json['website'] as String?,
      openingHours: (json['opening_hours'] as Map<String, dynamic>?)?.map(
        (k, v) => MapEntry(k, v as String),
      ) ?? {},
      priceLevel: (json['price_level'] as num?)?.toDouble(),
      amenities: (json['amenities'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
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
      'category': category.apiValue,
      'rating': rating,
      'review_count': reviewCount,
      'image_url': imageUrl,
      'images': images,
      'phone_number': phoneNumber,
      'website': website,
      'opening_hours': openingHours,
      'price_level': priceLevel,
      'amenities': amenities,
      'is_favorite': isFavorite,
      'distance': distance,
    };
  }

  Place copyWith({
    String? id,
    String? name,
    String? description,
    String? address,
    double? latitude,
    double? longitude,
    PlaceCategory? category,
    double? rating,
    int? reviewCount,
    String? imageUrl,
    List<String>? images,
    String? phoneNumber,
    String? website,
    Map<String, String>? openingHours,
    double? priceLevel,
    List<String>? amenities,
    bool? isFavorite,
    double? distance,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      imageUrl: imageUrl ?? this.imageUrl,
      images: images ?? this.images,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      website: website ?? this.website,
      openingHours: openingHours ?? this.openingHours,
      priceLevel: priceLevel ?? this.priceLevel,
      amenities: amenities ?? this.amenities,
      isFavorite: isFavorite ?? this.isFavorite,
      distance: distance ?? this.distance,
    );
  }
}

class NearbyPlacesResponse {
  final List<Place> places;
  final double centerLatitude;
  final double centerLongitude;
  final double radiusKm;

  NearbyPlacesResponse({
    required this.places,
    required this.centerLatitude,
    required this.centerLongitude,
    required this.radiusKm,
  });

  factory NearbyPlacesResponse.fromJson(Map<String, dynamic> json) {
    return NearbyPlacesResponse(
      places: (json['places'] as List<dynamic>?)
          ?.map((e) => Place.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      centerLatitude: (json['center_latitude'] as num).toDouble(),
      centerLongitude: (json['center_longitude'] as num).toDouble(),
      radiusKm: (json['radius_km'] as num).toDouble(),
    );
  }
}