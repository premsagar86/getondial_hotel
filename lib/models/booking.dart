import 'hotel.dart';
import 'room.dart';

enum BookingStatus { upcoming, completed, cancelled }

class Booking {
  final String id;
  final Hotel hotel;
  final Room room;
  final DateTime checkIn;
  final DateTime checkOut;
  final int guests;
  final int rooms;
  final double totalPrice;
  final BookingStatus status;
  final String confirmationCode;

  const Booking({
    required this.id,
    required this.hotel,
    required this.room,
    required this.checkIn,
    required this.checkOut,
    required this.guests,
    required this.rooms,
    required this.totalPrice,
    required this.status,
    required this.confirmationCode,
  });

  int get nights => checkOut.difference(checkIn).inDays;
}
