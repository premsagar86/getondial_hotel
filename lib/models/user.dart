class AppUser {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String memberTier; // e.g. "Gold Explorer"
  final int loyaltyPoints;
  final String avatarInitials;
  final String memberSince;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.memberTier,
    required this.loyaltyPoints,
    required this.avatarInitials,
    required this.memberSince,
  });
}
