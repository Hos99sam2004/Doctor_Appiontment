import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Entity/DoctorEntity.dart';

class DoctorProfileModel {
  final DoctorProfileEntity entity;

  DoctorProfileModel({required this.entity});

  Map<String, dynamic> toJson() {
    return {
      'p_full_name': entity.fullName,

      'p_phone': entity.phone,

      'p_avatar_url': entity.avatarUrl,

      'p_specialty_id': entity.specialtyId,

      'p_license_number': entity.licenseNumber,

      'p_experience_years': entity.experienceYears,

      'p_consultation_price': entity.consultationPrice,

      'p_about': entity.about,

      'p_clinic_name': entity.clinicName,

      'p_clinic_phone': entity.clinicPhone,

      'p_address': entity.address,

      'p_city': entity.city,

      'p_latitude': entity.latitude,

      'p_longitude': entity.longitude,

      'p_medical_license_url': entity.medicalLicenseUrl,

      'p_national_id_url': entity.nationalIdUrl,

      'p_certificate_url': entity.certificateUrl,
    };
  }
}
