import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/cubit/doctor_profile_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorClinicModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorProfileModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/repo/repo.dart';

class DoctorProfileCubit extends Cubit<DoctorProfileState> {
  final DoctorProfileRepo repo;

  DoctorProfileCubit(this.repo) : super(DoctorProfileInitial());

  Future<void> getDoctorProfile() async {
    emit(DoctorProfileLoading());
    try {
      final profile = await repo.getDoctorProfile();
      final clinic = await repo.getClinicInfo();
      emit(DoctorProfileLoaded(profile: profile, clinic: clinic));
    } catch (e) {
      emit(DoctorProfileError(message: e.toString()));
    }
  }

  Future<void> refreshProfile() async {
    await getDoctorProfile();
  }

  Future<void> updateDoctorProfile(DoctorProfileModel model) async {
    emit(DoctorProfileUpdating());
    try {
      await repo.updateDoctorProfile(model);
      emit(DoctorProfileUpdated());
      await getDoctorProfile();
    } catch (e) {
      emit(DoctorProfileError(message: e.toString()));
    }
  }

  Future<void> updateClinicInfo(DoctorClinicModel model) async {
    emit(DoctorProfileUpdating());
    try {
      await repo.updateClinicInfo(model);
      emit(DoctorProfileUpdated());
      await getDoctorProfile();
    } catch (e) {
      emit(DoctorProfileError(message: e.toString()));
    }
  }

  Future<void> uploadAvatar(File image) async {
    emit(AvatarUploading());
    try {
      final url = await repo.uploadAvatar(image);
      emit(AvatarUploaded(avatarUrl: url));
      await getDoctorProfile();
    } catch (e) {
      emit(DoctorProfileError(message: e.toString()));
    }
  }

  Future<void> changePassword(String currentPassword, String newPassword) async {
    emit(DoctorProfileUpdating());
    try {
      await repo.changePassword(currentPassword, newPassword);
      emit(DoctorProfileUpdated());
    } catch (e) {
      emit(DoctorProfileError(message: e.toString()));
    }
  }
}
