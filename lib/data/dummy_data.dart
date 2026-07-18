import '../models/hotel.dart';
import '../models/room.dart';
import '../models/review.dart';
import '../models/destination.dart';
import '../models/offer.dart';
import '../models/testimonial.dart';
import '../models/user.dart';

/// Central dummy-data source. In a production build this would be replaced
/// by API/repository calls — the rest of the app depends only on these
/// static lists, so swapping the data layer later needs no UI changes.
class DummyData {
  DummyData._();

  static String _img(String seed, {int w = 1200, int h = 800}) =>
      'https://picsum.photos/seed/$seed/$w/$h';

  // ---------------------------------------------------------------------
  // Rooms & Reviews (shared generators)
  // ---------------------------------------------------------------------
  static List<Room> _roomsFor(String hotelSeed, double basePrice) => [
        Room(
          id: '$hotelSeed-room-1',
          name: 'Deluxe King Room',
          image: _img('$hotelSeed-room1', w: 900, h: 620),
          bedType: '1 King Bed',
          maxOccupancy: 2,
          sizeSqm: 32,
          pricePerNight: basePrice,
          originalPrice: basePrice * 1.22,
          inclusions: const ['Free breakfast', 'Free WiFi', 'Free cancellation'],
          roomsLeft: 4,
        ),
        Room(
          id: '$hotelSeed-room-2',
          name: 'Premium Twin Room',
          image: _img('$hotelSeed-room2', w: 900, h: 620),
          bedType: '2 Twin Beds',
          maxOccupancy: 3,
          sizeSqm: 38,
          pricePerNight: basePrice * 1.28,
          originalPrice: basePrice * 1.5,
          inclusions: const ['Free breakfast', 'City view', 'Free WiFi'],
          roomsLeft: 2,
        ),
        Room(
          id: '$hotelSeed-room-3',
          name: 'Executive Suite',
          image: _img('$hotelSeed-room3', w: 900, h: 620),
          bedType: '1 King Bed + Sofa',
          maxOccupancy: 4,
          sizeSqm: 54,
          pricePerNight: basePrice * 1.85,
          originalPrice: basePrice * 2.2,
          inclusions: const ['Free breakfast', 'Lounge access', 'Free airport pickup'],
          roomsLeft: 1,
        ),
      ];

  static List<Review> _reviewsFor(String hotelSeed) => [
        Review(
          id: '$hotelSeed-rev-1',
          authorName: 'Ananya R.',
          authorInitials: 'AR',
          rating: 4.8,
          title: 'Stunning stay, would book again',
          comment:
              'The room was spotless, staff were attentive and the breakfast spread had great variety. Loved the skyline view from our floor.',
          tripType: 'Couple',
          date: 'May 2026',
          helpfulCount: 18,
        ),
        Review(
          id: '$hotelSeed-rev-2',
          authorName: 'Devraj K.',
          authorInitials: 'DK',
          rating: 4.5,
          title: 'Great location, minor wait at check-in',
          comment:
              'Everything close to shopping and transit. Check-in queue was long on a Friday evening but the room made up for it.',
          tripType: 'Business',
          date: 'April 2026',
          helpfulCount: 9,
        ),
        Review(
          id: '$hotelSeed-rev-3',
          authorName: 'Meera S.',
          authorInitials: 'MS',
          rating: 5.0,
          title: 'Perfect family getaway',
          comment:
              'Kids loved the pool, and the concierge arranged a great day-trip itinerary for us. Spacious rooms too.',
          tripType: 'Family',
          date: 'March 2026',
          helpfulCount: 25,
        ),
      ];

  static const List<String> _fullAmenities = [
    'Free WiFi',
    'Swimming Pool',
    'Spa & Wellness',
    'Fitness Center',
    'Airport Shuttle',
    'Restaurant',
    'Bar / Lounge',
    'Room Service',
    '24-Hour Front Desk',
    'Valet Parking',
    'Business Center',
    'Pet Friendly',
  ];

  static const List<String> _policies = [
    'Check-in from 2:00 PM, check-out until 11:00 AM',
    'Free cancellation up to 48 hours before check-in',
    'Government-issued photo ID required at check-in',
    'Smoking strictly in designated areas only',
    'Extra bed available on request at additional cost',
  ];

  // ---------------------------------------------------------------------
  // Hotels
  // ---------------------------------------------------------------------
  static final List<Hotel> hotels = [
    Hotel(
      id: 'h1',
      name: 'Aurora Skyline Residency',
      city: 'Hyderabad',
      country: 'India',
      area: 'Banjara Hills',
      rating: 4.7,
      reviewCount: 2140,
      ratingLabel: 'Exceptional',
      starClass: 5,
      pricePerNight: 8499,
      originalPrice: 10999,
      images: [
        _img('aurora-1'),
        _img('aurora-2'),
        _img('aurora-3'),
        _img('aurora-4'),
        _img('aurora-5'),
      ],
      amenities: _fullAmenities,
      description:
          'A glass-tower sanctuary above the city skyline, blending contemporary design with warm Deccan hospitality. Steps from Banjara Hills\' finest dining and boutique shopping.',
      latitude: 17.4126,
      longitude: 78.4483,
      isLuxury: true,
      distanceFromCenterKm: 1,
      rooms: _roomsFor('aurora', 8499),
      reviews: _reviewsFor('aurora'),
      policies: _policies,
      badge: 'Best Seller',
    ),
    Hotel(
      id: 'h2',
      name: 'Cyan Bay Grand Hotel',
      city: 'Goa',
      country: 'India',
      area: 'Candolim Beach',
      rating: 4.5,
      reviewCount: 1876,
      ratingLabel: 'Excellent',
      starClass: 5,
      pricePerNight: 12999,
      originalPrice: 15999,
      images: [
        _img('cyanbay-1'),
        _img('cyanbay-2'),
        _img('cyanbay-3'),
        _img('cyanbay-4'),
      ],
      amenities: _fullAmenities,
      description:
          'Beachfront luxury with infinity pools overlooking the Arabian Sea, private cabanas, and a sunset lounge crafted for slow, indulgent evenings.',
      latitude: 15.5185,
      longitude: 73.7645,
      isLuxury: true,
      distanceFromCenterKm: 3,
      rooms: _roomsFor('cyanbay', 12999),
      reviews: _reviewsFor('cyanbay'),
      policies: _policies,
      badge: 'Limited Deal',
    ),
    Hotel(
      id: 'h3',
      name: 'Violet Orchid Suites',
      city: 'Jaipur',
      country: 'India',
      area: 'Civil Lines',
      rating: 4.3,
      reviewCount: 964,
      ratingLabel: 'Very Good',
      starClass: 4,
      pricePerNight: 5299,
      originalPrice: 6899,
      images: [
        _img('orchid-1'),
        _img('orchid-2'),
        _img('orchid-3'),
      ],
      amenities: _fullAmenities.take(9).toList(),
      description:
          'Heritage-inspired courtyards meet modern comfort minutes from Jaipur\'s pink-city landmarks — ideal for culture-first travelers.',
      latitude: 26.9124,
      longitude: 75.7873,
      distanceFromCenterKm: 4,
      rooms: _roomsFor('orchid', 5299),
      reviews: _reviewsFor('orchid'),
      policies: _policies,
    ),
    Hotel(
      id: 'h4',
      name: 'Nebula Business Tower',
      city: 'Bengaluru',
      country: 'India',
      area: 'Whitefield',
      rating: 4.4,
      reviewCount: 1532,
      ratingLabel: 'Excellent',
      starClass: 5,
      pricePerNight: 7199,
      images: [
        _img('nebula-1'),
        _img('nebula-2'),
        _img('nebula-3'),
        _img('nebula-4'),
      ],
      amenities: _fullAmenities,
      description:
          'Purpose-built for the modern professional — high-speed connectivity, executive lounges, and a rooftop pool overlooking the tech corridor.',
      latitude: 12.9698,
      longitude: 77.7500,
      distanceFromCenterKm: 6,
      rooms: _roomsFor('nebula', 7199),
      reviews: _reviewsFor('nebula'),
      policies: _policies,
      badge: 'New',
    ),
    Hotel(
      id: 'h5',
      name: 'Indigo Harbour Palace',
      city: 'Mumbai',
      country: 'India',
      area: 'Marine Drive',
      rating: 4.8,
      reviewCount: 3021,
      ratingLabel: 'Exceptional',
      starClass: 5,
      pricePerNight: 15999,
      originalPrice: 19499,
      images: [
        _img('indigo-1'),
        _img('indigo-2'),
        _img('indigo-3'),
        _img('indigo-4'),
        _img('indigo-5'),
      ],
      amenities: _fullAmenities,
      description:
          'An Art Deco icon on the Queen\'s Necklace — panoramic sea-facing rooms, a Michelin-trained kitchen, and legendary sunset views.',
      latitude: 18.9432,
      longitude: 72.8233,
      isLuxury: true,
      distanceFromCenterKm: 1,
      rooms: _roomsFor('indigo', 15999),
      reviews: _reviewsFor('indigo'),
      policies: _policies,
      badge: 'Best Seller',
    ),
    Hotel(
      id: 'h6',
      name: 'Solstice Garden Retreat',
      city: 'Munnar',
      country: 'India',
      area: 'Tea Estate Road',
      rating: 4.6,
      reviewCount: 742,
      ratingLabel: 'Exceptional',
      starClass: 4,
      pricePerNight: 6499,
      originalPrice: 7999,
      images: [
        _img('solstice-1'),
        _img('solstice-2'),
        _img('solstice-3'),
      ],
      amenities: _fullAmenities.take(8).toList(),
      description:
          'Wake up to mist-covered tea gardens from your private balcony — a quiet escape built around wellness and slow mornings.',
      latitude: 10.0889,
      longitude: 77.0595,
      distanceFromCenterKm: 8,
      rooms: _roomsFor('solstice', 6499),
      reviews: _reviewsFor('solstice'),
      policies: _policies,
    ),
    Hotel(
      id: 'h7',
      name: 'Prism Grand Central',
      city: 'Delhi',
      country: 'India',
      area: 'Connaught Place',
      rating: 4.2,
      reviewCount: 1204,
      ratingLabel: 'Very Good',
      starClass: 4,
      pricePerNight: 6999,
      images: [
        _img('prism-1'),
        _img('prism-2'),
        _img('prism-3'),
      ],
      amenities: _fullAmenities,
      description:
          'Right at the capital\'s commercial heart — walk to iconic markets, museums, and metro links from a strikingly modern lobby.',
      latitude: 28.6315,
      longitude: 77.2167,
      distanceFromCenterKm: 2,
      rooms: _roomsFor('prism', 6999),
      reviews: _reviewsFor('prism'),
      policies: _policies,
      badge: 'Limited Deal',
    ),
    Hotel(
      id: 'h8',
      name: 'Opal Lakeside Manor',
      city: 'Udaipur',
      country: 'India',
      area: 'Lake Pichola',
      rating: 4.9,
      reviewCount: 1890,
      ratingLabel: 'Exceptional',
      starClass: 5,
      pricePerNight: 18999,
      originalPrice: 23999,
      images: [
        _img('opal-1'),
        _img('opal-2'),
        _img('opal-3'),
        _img('opal-4'),
      ],
      amenities: _fullAmenities,
      description:
          'A palace-inspired lakeside manor with private boat access, candle-lit terraces, and unmatched views of Lake Pichola at dusk.',
      latitude: 24.5854,
      longitude: 73.6842,
      isLuxury: true,
      distanceFromCenterKm: 2,
      rooms: _roomsFor('opal', 18999),
      reviews: _reviewsFor('opal'),
      policies: _policies,
      badge: 'Luxury Pick',
    ),
  ];

  static Hotel hotelById(String id) => hotels.firstWhere((h) => h.id == id, orElse: () => hotels.first);

  static List<Hotel> similarTo(Hotel hotel, {int limit = 4}) {
    return hotels.where((h) => h.id != hotel.id).take(limit).toList();
  }

  // ---------------------------------------------------------------------
  // Destinations
  // ---------------------------------------------------------------------
  static final List<Destination> destinations = [
    Destination(id: 'd1', name: 'Hyderabad', country: 'India', image: _img('dest-hyd', w: 700, h: 900), propertyCount: 812),
    Destination(id: 'd2', name: 'Goa', country: 'India', image: _img('dest-goa', w: 700, h: 900), propertyCount: 634),
    Destination(id: 'd3', name: 'Jaipur', country: 'India', image: _img('dest-jaipur', w: 700, h: 900), propertyCount: 528),
    Destination(id: 'd4', name: 'Mumbai', country: 'India', image: _img('dest-mumbai', w: 700, h: 900), propertyCount: 1042),
    Destination(id: 'd5', name: 'Bengaluru', country: 'India', image: _img('dest-blr', w: 700, h: 900), propertyCount: 711),
    Destination(id: 'd6', name: 'Udaipur', country: 'India', image: _img('dest-udaipur', w: 700, h: 900), propertyCount: 356),
  ];

  // ---------------------------------------------------------------------
  // Offers
  // ---------------------------------------------------------------------
  static final List<Offer> offers = [
    Offer(
      id: 'o1',
      title: 'Weekend Escapes',
      subtitle: 'Save big on 2-night getaways near you',
      image: _img('offer-weekend', w: 1000, h: 700),
      discountLabel: 'Up to 35% OFF',
      code: 'WEEKEND35',
    ),
    Offer(
      id: 'o2',
      title: 'Early Bird Luxury',
      subtitle: 'Book 30 days ahead for premium stays',
      image: _img('offer-earlybird', w: 1000, h: 700),
      discountLabel: 'Extra 20% OFF',
      code: 'EARLY20',
    ),
    Offer(
      id: 'o3',
      title: 'GetOnDial Members Deal',
      subtitle: 'Exclusive pricing for signed-in travelers',
      image: _img('offer-member', w: 1000, h: 700),
      discountLabel: 'Flat ₹1500 OFF',
      code: 'MEMBER1500',
    ),
  ];

  // ---------------------------------------------------------------------
  // Testimonials
  // ---------------------------------------------------------------------
  static final List<Testimonial> testimonials = [
    Testimonial(
      id: 't1',
      name: 'Rhea Kapoor',
      location: 'Mumbai, India',
      avatarInitials: 'RK',
      rating: 5.0,
      quote:
          'GetOnDial Stays found us a beachfront suite in Goa for half of what other apps quoted. The whole booking took under two minutes.',
    ),
    Testimonial(
      id: 't2',
      name: 'Arjun Mehta',
      location: 'Bengaluru, India',
      avatarInitials: 'AM',
      rating: 4.8,
      quote:
          'The filter panel actually understands what "business trip" means — fast WiFi, close to metro, and a proper desk. Never disappointed.',
    ),
    Testimonial(
      id: 't3',
      name: 'Sana Iyer',
      location: 'Delhi, India',
      avatarInitials: 'SI',
      rating: 5.0,
      quote:
          'Loved the transparency on pricing — no surprise taxes at checkout, and the free-cancellation badge is exactly as promised.',
    ),
    Testimonial(
      id: 't4',
      name: 'Farhan Ali',
      location: 'Hyderabad, India',
      avatarInitials: 'FA',
      rating: 4.9,
      quote:
          'The app feels premium without being complicated — booked a family trip to Munnar in one sitting, kids included in the planning.',
    ),
  ];

  // ---------------------------------------------------------------------
  // Current user (profile)
  // ---------------------------------------------------------------------
  static const AppUser currentUser = AppUser(
    id: 'u1',
    name: 'Aarav Sharma',
    email: 'aarav.sharma@example.com',
    phone: '+91 98765 43210',
    memberTier: 'Gold Explorer',
    loyaltyPoints: 12480,
    avatarInitials: 'AS',
    memberSince: '2022',
  );

  static const List<String> trendingCities = [
    'Hyderabad',
    'Goa',
    'Mumbai',
    'Jaipur',
    'Bengaluru',
    'Udaipur',
    'Munnar',
    'Delhi',
  ];
}
