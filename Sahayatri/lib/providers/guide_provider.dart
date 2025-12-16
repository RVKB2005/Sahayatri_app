import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sahayatri/models/guide_model.dart';
import 'package:sahayatri/services/mock_data_service.dart';
import 'package:sahayatri/services/backend_api_service.dart';

class GuideProvider with ChangeNotifier {
  final List<Guide> _guides = [];
  bool _isLoading = false;
  Position? _userLocation;

  List<Guide> get guides => _guides;
  bool get isLoading => _isLoading;

  // Filter guides based on criteria
  List<Guide> filteredGuides({
    double minRating = 0,
    double maxPrice = double.infinity,
    List<String> languages = const [],
    List<String> specializations = const [],
  }) {
    return _guides.where((guide) {
      final matchesRating = guide.rating >= minRating;
      final matchesPrice = guide.pricePerHour <= maxPrice;
      final matchesLanguages =
          languages.isEmpty ||
          languages.any((lang) => guide.languages.contains(lang));
      final matchesSpecializations =
          specializations.isEmpty ||
          specializations.any((spec) => guide.specializations.contains(spec));

      return matchesRating &&
          matchesPrice &&
          matchesLanguages &&
          matchesSpecializations;
    }).toList();
  }

  // Fetch guides from Backend API, fallback to MockDataService
  Future<void> fetchGuides() async {
    try {
      _isLoading = true;
      notifyListeners();

      // Get user's current location
      await _getUserLocation();

      // Try to get guides from backend API
      _guides.clear();
      
      try {
        final backendGuides = await BackendApiService.getAllGuides();
        if (backendGuides.isNotEmpty) {
          for (final guideData in backendGuides) {
            _guides.add(Guide.fromBackendResponse(guideData));
          }
          debugPrint('Loaded ${_guides.length} guides from backend');
        } else {
          // Fallback to mock data if backend returns empty
          _guides.addAll(MockDataService.guides);
          debugPrint('Using mock data - backend returned empty');
        }
      } catch (e) {
        debugPrint('Error fetching from backend, using mock data: $e');
        // Fallback to mock data on error
        _guides.addAll(MockDataService.guides);
      }

      // Sort by distance if we have user's location
      if (_userLocation != null) {
        _sortGuidesByDistance();
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      debugPrint('Error fetching guides: $e');
      // Don't rethrow, just show empty list or handle gracefully
    }
  }

  // Get user's current location
  Future<void> _getUserLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return;
      }

      _userLocation = await Geolocator.getCurrentPosition();
      notifyListeners();
    } catch (e) {
      debugPrint('Error getting location: $e');
    }
  }

  // Sort guides by distance from user
  void _sortGuidesByDistance() {
    if (_userLocation == null) return;

    _guides.sort((a, b) {
      final distanceA = _calculateDistance(
        _userLocation!.latitude,
        _userLocation!.longitude,
        a.location.latitude,
        a.location.longitude,
      );
      final distanceB = _calculateDistance(
        _userLocation!.latitude,
        _userLocation!.longitude,
        b.location.latitude,
        b.location.longitude,
      );
      return distanceA.compareTo(distanceB);
    });
  }

  // Calculate distance between two points in kilometers
  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2) / 1000;
  }

  // Book a guide - stores locally for now (can be extended to backend)
  Future<void> bookGuide({
    required String guideId,
    required DateTime date,
    required TimeOfDay time,
    required int duration,
    required String userId,
  }) async {
    try {
      // TODO: Implement booking API endpoint in backend
      // For now, just log the booking request
      debugPrint('Booking request: guideId=$guideId, userId=$userId, date=$date, duration=$duration');
      
      // Simulate successful booking
      await Future.delayed(const Duration(milliseconds: 500));
    } catch (e) {
      rethrow;
    }
  }
}
