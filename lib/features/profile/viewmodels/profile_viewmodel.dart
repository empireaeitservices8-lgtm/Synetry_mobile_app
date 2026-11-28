import 'package:flutter/material.dart';
import '../models/profile_model.dart';

class ProfileViewModel extends ChangeNotifier {
  static final ProfileViewModel _instance = ProfileViewModel._internal();
  factory ProfileViewModel() => _instance;
  ProfileViewModel._internal();

  ProfileModel _profile = const ProfileModel();

  ProfileModel get profile => _profile;

  void toggleNotifications(bool value) {
    _profile = _profile.copyWith(notificationsEnabled: value);
    notifyListeners();
  }

  void updateProfile({
    required String name,
    required String phone,
    String? imageUrl,
    bool clearImage = false,
  }) {
    String initials = 'AS';
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      initials = '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty && parts[0].isNotEmpty) {
      initials = parts[0][0].toUpperCase();
    }

    _profile = _profile.copyWith(
      name: name.trim(),
      phoneNumber: phone.trim(),
      avatarInitials: initials,
      profileImageUrl: clearImage ? null : (imageUrl ?? _profile.profileImageUrl),
      clearImage: clearImage,
    );
    notifyListeners();
  }

  void updateProfileImage(String? imageUrl) {
    _profile = _profile.copyWith(
      profileImageUrl: imageUrl,
      clearImage: imageUrl == null,
    );
    notifyListeners();
  }

  void resetToDefault() {
    _profile = const ProfileModel();
    notifyListeners();
  }
}
