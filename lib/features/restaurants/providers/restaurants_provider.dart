import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/features/restaurants/models/restaurant_models.dart';
import 'package:cambodia_travel_ai_mobile/features/restaurants/services/restaurants_api_service.dart';

class RestaurantsProvider extends ChangeNotifier {
  List<Restaurant> _restaurants = [];
  List<Restaurant> _filteredRestaurants = [];
  Restaurant? _selectedRestaurant;
  RestaurantSearchFilters _filters = RestaurantSearchFilters();
  bool _isLoading = false;
  bool _isSearching = false;
  String _searchQuery = '';
  String? _error;
  String _sortBy = 'rating';

  List<Restaurant> get restaurants => _filteredRestaurants.isNotEmpty ? _filteredRestaurants : _restaurants;
  List<Restaurant> get allRestaurants => _restaurants;
  Restaurant? get selectedRestaurant => _selectedRestaurant;
  RestaurantSearchFilters get filters => _filters;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String get searchQuery => _searchQuery;
  String? get error => _error;
  String get sortBy => _sortBy;

  RestaurantsProvider() {
    _loadRestaurants();
  }

  Future<void> _loadRestaurants({RestaurantSearchFilters? filters}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _restaurants = await RestaurantsApiService.getRestaurants(filters: filters ?? _filters);
      _applyFilters();
      _error = null;
    } catch (e) {
      _error = 'Failed to load restaurants: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchRestaurants(String query) async {
    if (query.trim().isEmpty) {
      _searchQuery = '';
      _filteredRestaurants = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    _searchQuery = query.trim();
    _error = null;
    notifyListeners();

    try {
      _filteredRestaurants = await RestaurantsApiService.searchRestaurants(query);
      _isSearching = false;
      notifyListeners();
    } catch (e) {
      _error = 'Search failed: $e';
      _isSearching = false;
      notifyListeners();
    }
  }

  Future<void> selectRestaurant(String restaurantId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _selectedRestaurant = await RestaurantsApiService.getRestaurantDetails(restaurantId);
      _error = null;
    } catch (e) {
      _error = 'Failed to load restaurant details: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateFilters(RestaurantSearchFilters filters) {
    _filters = filters;
    _sortBy = filters.sortBy ?? _sortBy;
    _loadRestaurants(filters: filters);
  }

  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    _filters = RestaurantSearchFilters(
      cuisineType: _filters.cuisineType,
      priceRange: _filters.priceRange,
      minRating: _filters.minRating,
      vegetarianFriendly: _filters.vegetarianFriendly,
      halal: _filters.halal,
      hasWifi: _filters.hasWifi,
      hasParking: _filters.hasParking,
      offersDelivery: _filters.offersDelivery,
      sortBy: sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadRestaurants(filters: _filters);
  }

  void setCuisineType(String? cuisineType) {
    _filters = RestaurantSearchFilters(
      cuisineType: cuisineType,
      priceRange: _filters.priceRange,
      minRating: _filters.minRating,
      vegetarianFriendly: _filters.vegetarianFriendly,
      halal: _filters.halal,
      hasWifi: _filters.hasWifi,
      hasParking: _filters.hasParking,
      offersDelivery: _filters.offersDelivery,
      sortBy: _filters.sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadRestaurants(filters: _filters);
  }

  void setPriceRange(String? priceRange) {
    _filters = RestaurantSearchFilters(
      cuisineType: _filters.cuisineType,
      priceRange: priceRange,
      minRating: _filters.minRating,
      vegetarianFriendly: _filters.vegetarianFriendly,
      halal: _filters.halal,
      hasWifi: _filters.hasWifi,
      hasParking: _filters.hasParking,
      offersDelivery: _filters.offersDelivery,
      sortBy: _filters.sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadRestaurants(filters: _filters);
  }

  void setMinRating(double? rating) {
    _filters = RestaurantSearchFilters(
      cuisineType: _filters.cuisineType,
      priceRange: _filters.priceRange,
      minRating: rating,
      vegetarianFriendly: _filters.vegetarianFriendly,
      halal: _filters.halal,
      hasWifi: _filters.hasWifi,
      hasParking: _filters.hasParking,
      offersDelivery: _filters.offersDelivery,
      sortBy: _filters.sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadRestaurants(filters: _filters);
  }

  void toggleVegetarianFriendly() {
    _filters = RestaurantSearchFilters(
      cuisineType: _filters.cuisineType,
      priceRange: _filters.priceRange,
      minRating: _filters.minRating,
      vegetarianFriendly: !(_filters.vegetarianFriendly ?? false),
      halal: _filters.halal,
      hasWifi: _filters.hasWifi,
      hasParking: _filters.hasParking,
      offersDelivery: _filters.offersDelivery,
      sortBy: _filters.sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadRestaurants(filters: _filters);
  }

  void toggleHalal() {
    _filters = RestaurantSearchFilters(
      cuisineType: _filters.cuisineType,
      priceRange: _filters.priceRange,
      minRating: _filters.minRating,
      vegetarianFriendly: _filters.vegetarianFriendly,
      halal: !(_filters.halal ?? false),
      hasWifi: _filters.hasWifi,
      hasParking: _filters.hasParking,
      offersDelivery: _filters.offersDelivery,
      sortBy: _filters.sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadRestaurants(filters: _filters);
  }

  void _applyFilters() {
    _filteredRestaurants = [];
  }

  void clearFilters() {
    _filters = RestaurantSearchFilters();
    _searchQuery = '';
    _filteredRestaurants = [];
    _loadRestaurants();
  }

  Future<void> loadNearbyRestaurants(double latitude, double longitude, {double radiusKm = 5}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _restaurants = await RestaurantsApiService.getNearbyRestaurants(
        latitude: latitude,
        longitude: longitude,
        radiusKm: radiusKm,
      );
      _applyFilters();
      _error = null;
    } catch (e) {
      _error = 'Failed to load nearby restaurants: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(String restaurantId) async {
    // TODO: Implement when API supports it
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearSelection() {
    _selectedRestaurant = null;
    notifyListeners();
  }
}