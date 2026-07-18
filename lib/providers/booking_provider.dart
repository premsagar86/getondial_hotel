import 'package:flutter/foundation.dart';
import '../models/hotel.dart';
import '../models/room.dart';
import '../models/booking.dart';

class BookingProvider extends ChangeNotifier {
  Hotel? selectedHotel;
  Room? selectedRoom;
  DateTime checkIn = DateTime.now().add(const Duration(days: 3));
  DateTime checkOut = DateTime.now().add(const Duration(days: 5));
  int guests = 2;
  int roomCount = 1;

  final List<Booking> _bookings = [
    // A couple of pre-seeded bookings so the Profile page has content.
  ];

  List<Booking> get bookings => List.unmodifiable(_bookings);

  void startBooking({
    required Hotel hotel,
    required Room room,
    required DateTime checkIn,
    required DateTime checkOut,
    required int guests,
    required int roomCount,
  }) {
    selectedHotel = hotel;
    selectedRoom = room;
    this.checkIn = checkIn;
    this.checkOut = checkOut;
    this.guests = guests;
    this.roomCount = roomCount;
    notifyListeners();
  }

  int get nights => checkOut.difference(checkIn).inDays.clamp(1, 365);

  double get roomSubtotal => (selectedRoom?.pricePerNight ?? 0) * nights * roomCount;
  double get taxesAndFees => roomSubtotal * 0.12;
  double get total => roomSubtotal + taxesAndFees;

  Booking confirmBooking() {
    final booking = Booking(
      id: 'bk-${DateTime.now().millisecondsSinceEpoch}',
      hotel: selectedHotel!,
      room: selectedRoom!,
      checkIn: checkIn,
      checkOut: checkOut,
      guests: guests,
      rooms: roomCount,
      totalPrice: total,
      status: BookingStatus.upcoming,
      confirmationCode: 'GOD${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
    );
    _bookings.insert(0, booking);
    notifyListeners();
    return booking;
  }
}
