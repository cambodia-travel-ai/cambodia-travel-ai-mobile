import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/features/hotels/models/hotel_models.dart';
import 'package:cambodia_travel_ai_mobile/features/hotels/services/hotels_api_service.dart';

class HotelsProvider extends ChangeNotifier {
  List<Hotel> _hotels = [];
  List<Hotel> _filteredHotels = [];
  Hotel? _selectedHotel;
  HotelSearchFilters _filters = HotelSearchFilters();
  bool _isLoading = false;
  bool _isSearching = false;
  String _searchQuery = '';
  String? _error;
  String _sortBy = 'rating'; // rating, price_asc, price_desc, distance

  List<Hotel> get hotels => _filteredHotels.isNotEmpty ? _filteredHotels : _hotels;
  List<Hotel> get allHotels => _hotels;
  Hotel? get selectedHotel => _selectedHotel;
  HotelSearchFilters get filters => _filters;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String get searchQuery => _searchQuery;
  String? get error => _error;
  String get sortBy => _sortBy;

  HotelsProvider() {
    _loadHotels();
  }

  Future<void> _loadHotels({HotelSearchFilters? filters}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _hotels = await HotelsApiService.getHotels(filters: filters ?? _filters);
      _applyFilters();
      _error = null;
    } catch (e) {
      _error = 'Failed to load hotels: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchHotels(String query) async {
    if (query.trim().isEmpty) {
      _searchQuery = '';
      _filteredHotels = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    _searchQuery = query.trim();
    _error = null;
    notifyListeners();

    try {
      _filteredHotels = await HotelsApiService.searchHotels(query);
      _isSearching = false;
      notifyListeners();
    } catch (e) {
      _error = 'Search failed: $e';
      _isSearching = false;
      notifyListeners();
    }
  }

  Future<void> selectHotel(String hotelId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _selectedHotel = await HotelsApiService.getHotelDetails(hotelId);
      _error = null;
    } catch (e) {
      _error = 'Failed to load hotel details: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateFilters(HotelSearchFilters filters) {
    _filters = filters;
    _sortBy = filters.sortBy ?? _sortBy;
    _loadHotels(filters: filters);
  }

  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    _filters = HotelSearchFilters(
      minPrice: _filters.minPrice,
      maxPrice: _filters.maxPrice,
      minRating: _filters.minRating,
      amenities: _filters.amenities,
      sortBy: sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadHotels(filters: _filters);
  }

  void setPriceRange(double? min, double? max) {
    _filters = HotelSearchFilters(
      minPrice: min,
      maxPrice: max,
      minRating: _filters.minRating,
      amenities: _filters.amenities,
      sortBy: _filters.sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadHotels(filters: _filters);
  }

  void setMinRating(double? rating) {
    _filters = HotelSearchFilters(
      minPrice: _filters.minPrice,
      maxPrice: _filters.maxPrice,
      minRating: rating,
      amenities: _filters.amenities,
      sortBy: _filters.sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadHotels(filters: _filters);
  }

  void toggleAmenity(String amenity) {
    final newAmenities = List<String>.from(_filters.amenities);
    if (newAmenities.contains(amenity)) {
      newAmenities.remove(amenity);
    } else {
      newAmenities.add(amenity);
    }
    _filters = HotelSearchFilters(
      minPrice: _filters.minPrice,
      maxPrice: _filters.maxPrice,
      minRating: _filters.minRating,
      amenities: newAmenities,
      sortBy: _filters.sortBy,
      latitude: _filters.latitude,
      longitude: _filters.longitude,
      radiusKm: _filters.radiusKm,
    );
    _loadHotels(filters: _filters);
  }

  void _applyFilters() {
    // Filters are applied in the API call
    _filteredHotels = [];
  }

  void clearFilters() {
    _filters = HotelSearchFilters();
    _searchQuery = '';
    _filteredHotels = [];
    _loadHotels();
  }

  Future<void> loadNearbyHotels(double latitude, double longitude, {double radiusKm = 10}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _hotels = await HotelsApiService.getNearbyHotels(
        latitude: latitude,
        longitude: longitude,
        radiusKm: radiusKm,
      );
      _applyFilters();
      _error = null;
    } catch (e) {
      _error = 'Failed to load nearby hotels: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(String hotelId) async {
    // TODO: Implement when API supports it
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearSelection() {
    _selectedHotel = null;
    notifyListeners();
  }
}