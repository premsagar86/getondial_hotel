import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../data/dummy_data.dart';
import '../models/hotel.dart';

enum SortOption { recommended, priceLowToHigh, priceHighToLow, ratingHighToLow, distance }

class SearchProvider extends ChangeNotifier {
  String destination = 'Hyderabad';
  DateTime checkIn = DateTime.now().add(const Duration(days: 3));
  DateTime checkOut = DateTime.now().add(const Duration(days: 5));
  int guests = 2;
  int rooms = 1;

  // Filters
  RangeValues _priceRange = const RangeValues(2000, 20000);
  final Set<int> _starFilters = {};
  final Set<String> _amenityFilters = {};
  double _minRating = 0;
  bool _freeCancellationOnly = false;
  SortOption sortOption = SortOption.recommended;
  int currentPage = 1;
  static const int pageSize = 6;

  RangeValues get priceRange => _priceRange;
  Set<int> get starFilters => _starFilters;
  Set<String> get amenityFilters => _amenityFilters;
  double get minRating => _minRating;
  bool get freeCancellationOnly => _freeCancellationOnly;

  void updateDestination(String value) {
    destination = value;
    notifyListeners();
  }

  void updateDates(DateTime inDate, DateTime outDate) {
    checkIn = inDate;
    checkOut = outDate;
    notifyListeners();
  }

  void updateGuestsRooms(int g, int r) {
    guests = g;
    rooms = r;
    notifyListeners();
  }

  void updatePriceRange(RangeValues range) {
    _priceRange = range;
    currentPage = 1;
    notifyListeners();
  }

  void toggleStar(int star) {
    if (_starFilters.contains(star)) {
      _starFilters.remove(star);
    } else {
      _starFilters.add(star);
    }
    currentPage = 1;
    notifyListeners();
  }

  void toggleAmenity(String amenity) {
    if (_amenityFilters.contains(amenity)) {
      _amenityFilters.remove(amenity);
    } else {
      _amenityFilters.add(amenity);
    }
    currentPage = 1;
    notifyListeners();
  }

  void updateMinRating(double value) {
    _minRating = value;
    currentPage = 1;
    notifyListeners();
  }

  void toggleFreeCancellation(bool value) {
    _freeCancellationOnly = value;
    currentPage = 1;
    notifyListeners();
  }

  void updateSort(SortOption option) {
    sortOption = option;
    notifyListeners();
  }

  void goToPage(int page) {
    currentPage = page;
    notifyListeners();
  }

  void clearFilters() {
    _priceRange = const RangeValues(2000, 20000);
    _starFilters.clear();
    _amenityFilters.clear();
    _minRating = 0;
    _freeCancellationOnly = false;
    currentPage = 1;
    notifyListeners();
  }

  List<Hotel> get filteredHotels {
    var results = DummyData.hotels.where((hotel) {
      final inPriceRange = hotel.pricePerNight >= _priceRange.start && hotel.pricePerNight <= _priceRange.end;
      final matchesStar = _starFilters.isEmpty || _starFilters.contains(hotel.starClass);
      final matchesAmenities =
          _amenityFilters.isEmpty || _amenityFilters.every((a) => hotel.amenities.contains(a));
      final matchesRating = hotel.rating >= _minRating;
      final matchesCancellation = !_freeCancellationOnly || hotel.hasFreeCancellation;
      return inPriceRange && matchesStar && matchesAmenities && matchesRating && matchesCancellation;
    }).toList();

    switch (sortOption) {
      case SortOption.priceLowToHigh:
        results.sort((a, b) => a.pricePerNight.compareTo(b.pricePerNight));
        break;
      case SortOption.priceHighToLow:
        results.sort((a, b) => b.pricePerNight.compareTo(a.pricePerNight));
        break;
      case SortOption.ratingHighToLow:
        results.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.distance:
        results.sort((a, b) => a.distanceFromCenterKm.compareTo(b.distanceFromCenterKm));
        break;
      case SortOption.recommended:
        break;
    }
    return results;
  }

  List<Hotel> get paginatedHotels {
    final all = filteredHotels;
    final start = (currentPage - 1) * pageSize;
    if (start >= all.length) return [];
    final end = (start + pageSize).clamp(0, all.length);
    return all.sublist(start, end);
  }

  int get totalPages {
    final count = filteredHotels.length;
    return count == 0 ? 1 : (count / pageSize).ceil();
  }

  int get nights => checkOut.difference(checkIn).inDays.clamp(1, 365);
}
