class DoctorProfileEntity {
  final String fullName;
  final String phone;
  final String avatarUrl;

  final String specialtyId;
  final String licenseNumber;
  final int experienceYears;
  final double consultationPrice;
  final String about;

  final String clinicName;
  final String clinicPhone;
  final String address;
  final String city;

  final double latitude;
  final double longitude;

  final String medicalLicenseUrl;
  final String? nationalIdUrl;
  final String? certificateUrl;

  DoctorProfileEntity({
    required this.fullName,
    required this.phone,
    required this.avatarUrl,

    required this.specialtyId,
    required this.licenseNumber,
    required this.experienceYears,
    required this.consultationPrice,
    required this.about,

    required this.clinicName,
    required this.clinicPhone,
    required this.address,
    required this.city,

    required this.latitude,
    required this.longitude,

    required this.medicalLicenseUrl,
    this.nationalIdUrl,
    this.certificateUrl,
  });
}
