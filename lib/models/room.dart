class Room {
  final String id;
  final String name;
  final String image;
  final String bedType;
  final int maxOccupancy;
  final double sizeSqm;
  final double pricePerNight;
  final double? originalPrice;
  final List<String> inclusions;
  final bool freeCancellation;
  final int roomsLeft;

  const Room({
    required this.id,
    required this.name,
    required this.image,
    required this.bedType,
    required this.maxOccupancy,
    required this.sizeSqm,
    required this.pricePerNight,
    this.originalPrice,
    this.inclusions = const [],
    this.freeCancellation = true,
    this.roomsLeft = 5,
  });
}
