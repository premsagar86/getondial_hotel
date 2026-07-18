import 'package:flutter/foundation.dart';
import '../models/hotel.dart';

class WishlistProvider extends ChangeNotifier {
  final Set<String> _wishlistIds = {};
  final Map<String, Hotel> _hotelCache = {};

  bool isWishlisted(String hotelId) => _wishlistIds.contains(hotelId);

  List<Hotel> get wishlistedHotels =>
      _wishlistIds.map((id) => _hotelCache[id]).whereType<Hotel>().toList();

  int get count => _wishlistIds.length;

  void toggle(Hotel hotel) {
    if (_wishlistIds.contains(hotel.id)) {
      _wishlistIds.remove(hotel.id);
    } else {
      _wishlistIds.add(hotel.id);
      _hotelCache[hotel.id] = hotel;
    }
    notifyListeners();
  }

  void remove(String hotelId) {
    _wishlistIds.remove(hotelId);
    notifyListeners();
  }
}
