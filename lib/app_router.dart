import 'package:go_router/go_router.dart';
import 'features/home/home_page.dart';
import 'features/search/search_results_page.dart';
import 'features/hotel_details/hotel_details_page.dart';
import 'features/booking/booking_page.dart';
import 'features/profile/profile_page.dart';
import 'features/wishlist/wishlist_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(path: '/search', builder: (context, state) => const SearchResultsPage()),
    GoRoute(
      path: '/hotel/:id',
      builder: (context, state) => HotelDetailsPage(hotelId: state.pathParameters['id']!),
    ),
    GoRoute(path: '/booking', builder: (context, state) => const BookingPage()),
    GoRoute(path: '/profile', builder: (context, state) => const ProfilePage()),
    GoRoute(path: '/wishlist', builder: (context, state) => const WishlistPage()),
  ],
);
