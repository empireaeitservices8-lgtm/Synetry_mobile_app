class RegistrationModel {
  final String fullName;
  final DateTime? dateOfBirth;
  final String place;
  final String educationalQualification;

  const RegistrationModel({
    this.fullName = '',
    this.dateOfBirth,
    this.place = '',
    this.educationalQualification = '',
  });

  RegistrationModel copyWith({
    String? fullName,
    DateTime? dateOfBirth,
    String? place,
    String? educationalQualification,
  }) {
    return RegistrationModel(
      fullName: fullName ?? this.fullName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      place: place ?? this.place,
      educationalQualification:
          educationalQualification ?? this.educationalQualification,
    );
  }

  bool get isValid =>
      fullName.trim().length >= 2 &&
      dateOfBirth != null &&
      place.trim().isNotEmpty &&
      educationalQualification.trim().isNotEmpty;
}
