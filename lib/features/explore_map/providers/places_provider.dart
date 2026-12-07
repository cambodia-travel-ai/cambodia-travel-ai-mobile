import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/features/explore_map/models/place_models.dart';
import 'package:cambodia_travel_ai_mobile/features/explore_map/services/places_api_service.dart';

class PlacesProvider extends ChangeNotifier {
  List<Place> _places = [];
  List<Place> _filteredPlaces = [];
  Place? _selectedPlace;
  PlaceCategory? _selectedCategory;
  bool _isLoading = false;
  bool _isSearching = false;
  String _searchQuery = '';
  String? _error;
  double _userLatitude = 11.5564; // Default: Phnom Penh
  double _userLongitude = 104.9282;
  double _searchRadius = 10.0; // km

  List<Place> get places => _filteredPlaces.isNotEmpty ? _filteredPlaces : _places;
  List<Place> get allPlaces => _places;
  Place? get selectedPlace => _selectedPlace;
  PlaceCategory? get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String get searchQuery => _searchQuery;
  String? get error => _error;
  double get userLatitude => _userLatitude;
  double get userLongitude => _userLongitude;
  double get searchRadius => _searchRadius;

  PlacesProvider() {
    _loadPlaces();
  }

  Future<void> _loadPlaces({PlaceCategory? category}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _places = await PlacesApiService.getPlaces(category: category);
      _applyFilters();
      _error = null;
    } catch (e) {
      _error = 'Failed to load places: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadNearbyPlaces({PlaceCategory? category}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await PlacesApiService.getNearbyPlaces(
        latitude: _userLatitude,
        longitude: _userLongitude,
        radiusKm: _searchRadius,
        category: category,
      );
      _places = response.places;
      _applyFilters();
      _error = null;
    } catch (e) {
      _error = 'Failed to load nearby places: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchPlaces(String query) async {
    if (query.trim().isEmpty) {
      _searchQuery = '';
      _filteredPlaces = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    _searchQuery = query.trim();
    _error = null;
    notifyListeners();

    try {
      _filteredPlaces = await PlacesApiService.searchPlaces(query);
      _isSearching = false;
      notifyListeners();
    } catch (e) {
      _error = 'Search failed: $e';
      _isSearching = false;
      notifyListeners();
    }
  }

  Future<void> selectPlace(String placeId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final place = await PlacesApiService.getPlaceDetails(placeId);
      _selectedPlace = place;
      _error = null;
    } catch (e) {
      _error = 'Failed to load place details: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCategory(PlaceCategory? category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    if (_selectedCategory != null) {
      _filteredPlaces = _places.where((p) => p.category == _selectedCategory).toList();
    } else {
      _filteredPlaces = [];
    }
  }

  void clearFilters() {
    _selectedCategory = null;
    _searchQuery = '';
    _filteredPlaces = [];
    notifyListeners();
  }

  Future<void> updateUserLocation(double latitude, double longitude) async {
    _userLatitude = latitude;
    _userLongitude = longitude;
    await loadNearbyPlaces();
  }

  void setSearchRadius(double radius) {
    _searchRadius = radius;
    notifyListeners();
  }

  Future<void> toggleFavorite(String placeId) async {
    final placeIndex = _places.indexWhere((p) => p.id == placeId);
    if (placeIndex == -1) return;

    final currentPlace = _places[placeIndex];
    final newFavoriteStatus = !currentPlace.isFavorite;

    try {
      final updatedPlace = await PlacesApiService.toggleFavorite(placeId, newFavoriteStatus);
      _places[placeIndex] = updatedPlace;
      if (_selectedPlace?.id == placeId) {
        _selectedPlace = updatedPlace;
      }
      _applyFilters();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update favorite: $e';
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearSelection() {
    _selectedPlace = null;
    notifyListeners();
  }
}