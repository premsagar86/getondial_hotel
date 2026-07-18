class Review {
  final String id;
  final String authorName;
  final String authorInitials;
  final double rating;
  final String title;
  final String comment;
  final String tripType; // e.g. "Couple", "Family", "Solo"
  final String date;
  final int helpfulCount;

  const Review({
    required this.id,
    required this.authorName,
    required this.authorInitials,
    required this.rating,
    required this.title,
    required this.comment,
    required this.tripType,
    required this.date,
    this.helpfulCount = 0,
  });
}
