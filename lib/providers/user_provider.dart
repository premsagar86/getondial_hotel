import 'package:flutter/foundation.dart';
import '../data/dummy_data.dart';
import '../models/user.dart';

class UserProvider extends ChangeNotifier {
  AppUser _user = DummyData.currentUser;
  bool isSignedIn = true;

  AppUser get user => _user;

  void updateProfile({String? name, String? phone}) {
    _user = AppUser(
      id: _user.id,
      name: name ?? _user.name,
      email: _user.email,
      phone: phone ?? _user.phone,
      memberTier: _user.memberTier,
      loyaltyPoints: _user.loyaltyPoints,
      avatarInitials: _user.avatarInitials,
      memberSince: _user.memberSince,
    );
    notifyListeners();
  }

  void signOut() {
    isSignedIn = false;
    notifyListeners();
  }

  void signIn() {
    isSignedIn = true;
    notifyListeners();
  }
}
