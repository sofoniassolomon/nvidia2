import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required int id,
    required String username,
    required String email,
    required String firstName,
    required String lastName,
    required String fullName,
    required String role,
    required String roleDisplay,
    String? phone,
    required String dateJoined,
    String? lastLogin,
    required bool isVerified,
    String? avatarUrl,
    required String system,
    required bool mustChangePassword,
    @Default(false) bool onboardingComplete,
    PatientProfile? patientProfile,
    DoctorProfile? doctorProfile,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  String get displayName {
    if (firstName.isNotEmpty || lastName.isNotEmpty) {
      return '$firstName $lastName'.trim();
    }
    return username;
  }
}

@freezed
class PatientProfile with _$PatientProfile {
  const factory PatientProfile({
    required int user,
    String? mrn,
    String? dateOfBirth,
    String? sex,
    String? bloodType,
    Map<String, dynamic>? allergies,
    Map<String, dynamic>? conditions,
    Map<String, dynamic>? currentMedications,
    String? emergencyContactName,
    String? emergencyContactPhone,
    String? preferredLanguage,
    String? consentGivenAt,
    bool? consentExternalSharing,
    String? consentVersion,
  }) = _PatientProfile;

  factory PatientProfile.fromJson(Map<String, dynamic> json) => _$PatientProfileFromJson(json);
}

@freezed
class DoctorProfile with _$DoctorProfile {
  const factory DoctorProfile({
    required int id,
    required String username,
    required String email,
    required String firstName,
    required String lastName,
    required String fullName,
    String? phone,
    String? specialty,
    String? specialtyDisplay,
    String? subspecialty,
    String? aboutMe,
    String? education,
    String? licenseNumber,
    double? consultationFee,
    String? languages,
    required bool isVerified,
    String? verificationStatus,
    String? avatarUrl,
  }) = _DoctorProfile;

  factory DoctorProfile.fromJson(Map<String, dynamic> json) => _$DoctorProfileFromJson(json);
}