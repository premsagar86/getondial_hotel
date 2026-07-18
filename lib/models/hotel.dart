import 'room.dart';
import 'review.dart';

class Hotel {
  final String id;
  final String name;
  final String city;
  final String country;
  final String area;
  final double rating; // out of 5
  final int reviewCount;
  final String ratingLabel; // e.g. "Exceptional"
  final int starClass; // 1-5 star property
  final double pricePerNight;
  final double? originalPrice;
  final String currency;
  final List<String> images;
  final List<String> amenities;
  final String description;
  final double latitude;
  final double longitude;
  final bool isLuxury;
  final bool hasFreeCancellation;
  final bool payAtHotel;
  final int distanceFromCenterKm;
  final List<Room> rooms;
  final List<Review> reviews;
  final List<String> policies;
  final String badge; // e.g. "Best Seller", "Limited Deal"

  const Hotel({
    required this.id,
    required this.name,
    required this.city,
    required this.country,
    required this.area,
    required this.rating,
    required this.reviewCount,
    required this.ratingLabel,
    required this.starClass,
    required this.pricePerNight,
    this.originalPrice,
    this.currency = '₹',
    required this.images,
    required this.amenities,
    required this.description,
    required this.latitude,
    required this.longitude,
    this.isLuxury = false,
    this.hasFreeCancellation = true,
    this.payAtHotel = false,
    this.distanceFromCenterKm = 2,
    this.rooms = const [],
    this.reviews = const [],
    this.policies = const [],
    this.badge = '',
  });

  double get discountPercent {
    if (originalPrice == null || originalPrice == 0) return 0;
    return ((originalPrice! - pricePerNight) / originalPrice! * 100);
  }

  String get coverImage => images.isNotEmpty ? images.first : '';
}
