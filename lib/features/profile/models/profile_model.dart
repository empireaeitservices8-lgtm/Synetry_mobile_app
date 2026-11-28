class ProfileModel {
  final String name;
  final String phoneNumber;
  final String email;
  final bool notificationsEnabled;
  final String avatarInitials;
  final String? profileImageUrl;

  const ProfileModel({
    this.name = 'Aryan Sharma',
    this.phoneNumber = '+91 98765 43210',
    this.email = 'aryan.sharma@synentry.com',
    this.notificationsEnabled = true,
    this.avatarInitials = 'AS',
    this.profileImageUrl,
  });

  ProfileModel copyWith({
    String? name,
    String? phoneNumber,
    String? email,
    bool? notificationsEnabled,
    String? avatarInitials,
    String? profileImageUrl,
    bool clearImage = false,
  }) {
    return ProfileModel(
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      avatarInitials: avatarInitials ?? this.avatarInitials,
      profileImageUrl: clearImage ? null : (profileImageUrl ?? this.profileImageUrl),
    );
  }
}
