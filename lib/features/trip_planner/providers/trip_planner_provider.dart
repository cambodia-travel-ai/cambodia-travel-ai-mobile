import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/features/trip_planner/models/trip_models.dart';
import 'package:cambodia_travel_ai_mobile/features/trip_planner/services/trip_planner_api_service.dart';

class TripPlannerProvider extends ChangeNotifier {
  TripPlanRequest? _currentRequest;
  GeneratedTrip? _generatedTrip;
  List<GeneratedTrip> _savedTrips = [];
  bool _isGenerating = false;
  bool _isLoading = false;
  String? _error;
  int _currentStep = 0;

  TripPlanRequest? get currentRequest => _currentRequest;
  GeneratedTrip? get generatedTrip => _generatedTrip;
  List<GeneratedTrip> get savedTrips => _savedTrips;
  bool get isGenerating => _isGenerating;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get currentStep => _currentStep;
  bool get canGenerate => _currentRequest != null && _isRequestValid();

  bool _isRequestValid() {
    if (_currentRequest == null) return false;
    return _currentRequest!.destination.isNotEmpty &&
           _currentRequest!.startingLocation.isNotEmpty &&
           _currentRequest!.numberOfDays > 0 &&
           _currentRequest!.numberOfTravelers > 0 &&
           _currentRequest!.budget > 0;
  }

  void setRequest(TripPlanRequest request) {
    _currentRequest = request;
    _generatedTrip = null;
    _error = null;
    notifyListeners();
  }

  void updateRequest({
    String? destination,
    String? startingLocation,
    DateTime? travelDate,
    int? numberOfDays,
    int? numberOfTravelers,
    double? budget,
    TravelStyle? travelStyle,
    String? additionalPreferences,
  }) {
    if (_currentRequest == null) {
      _currentRequest = TripPlanRequest(
        destination: destination ?? '',
        startingLocation: startingLocation ?? '',
        travelDate: travelDate ?? DateTime.now().add(const Duration(days: 30)),
        numberOfDays: numberOfDays ?? 3,
        numberOfTravelers: numberOfTravelers ?? 2,
        budget: budget ?? 1000,
        travelStyle: travelStyle ?? TravelStyle.culture,
        additionalPreferences: additionalPreferences ?? '',
      );
    } else {
      _currentRequest = TripPlanRequest(
        destination: destination ?? _currentRequest!.destination,
        startingLocation: startingLocation ?? _currentRequest!.startingLocation,
        travelDate: travelDate ?? _currentRequest!.travelDate,
        numberOfDays: numberOfDays ?? _currentRequest!.numberOfDays,
        numberOfTravelers: numberOfTravelers ?? _currentRequest!.numberOfTravelers,
        budget: budget ?? _currentRequest!.budget,
        travelStyle: travelStyle ?? _currentRequest!.travelStyle,
        additionalPreferences: additionalPreferences ?? _currentRequest!.additionalPreferences,
      );
    }
    notifyListeners();
  }

  void setStep(int step) {
    _currentStep = step;
    notifyListeners();
  }

  Future<void> generateTrip() async {
    if (_currentRequest == null || !_isRequestValid()) return;

    _isGenerating = true;
    _error = null;
    notifyListeners();

    try {
      _generatedTrip = await TripPlannerApiService.generateTrip(_currentRequest!);
      _error = null;
    } catch (e) {
      _error = 'Failed to generate trip: $e';
      _generatedTrip = null;
    } finally {
      _isGenerating = false;
      notifyListeners();
    }
  }

  Future<void> saveTrip() async {
    if (_generatedTrip == null) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final savedTrip = await TripPlannerApiService.saveTrip(_generatedTrip!);
      _savedTrips.insert(0, savedTrip);
      _generatedTrip = savedTrip;
      _error = null;
    } catch (e) {
      _error = 'Failed to save trip: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadSavedTrips() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _savedTrips = await TripPlannerApiService.getSavedTrips();
      _error = null;
    } catch (e) {
      _error = 'Failed to load saved trips: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteSavedTrip(String tripId) async {
    try {
      await TripPlannerApiService.deleteSavedTrip(tripId);
      _savedTrips.removeWhere((t) => t.id == tripId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete trip: $e';
      notifyListeners();
    }
  }

  void clearGeneratedTrip() {
    _generatedTrip = null;
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void reset() {
    _currentRequest = null;
    _generatedTrip = null;
    _currentStep = 0;
    _error = null;
    notifyListeners();
  }
}