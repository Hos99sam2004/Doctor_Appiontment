import 'dart:io';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorClinicModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorProfileModel.dart';

abstract class DoctorProfileRepo {
  Future<DoctorProfileModel> getDoctorProfile();
  Future<DoctorClinicModel?> getClinicInfo();
  Future<void> updateDoctorProfile(DoctorProfileModel model);
  Future<void> updateClinicInfo(DoctorClinicModel model);
  Future<String> uploadAvatar(File image);
  Future<void> changePassword(String currentPassword, String newPassword);
}
