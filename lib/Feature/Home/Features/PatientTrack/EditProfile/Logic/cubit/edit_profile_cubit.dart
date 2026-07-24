import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/Logic/cubit/edit_profile_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/Logic/repo/edit_profile_repo.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  final EditProfileRepo repo;

  EditProfileCubit(this.repo) : super(EditProfileInitial());

  void loadProfile() async {
    emit(EditProfileLoading());
    try {
      final p = await repo.getCurrentProfile();
      emit(EditProfileLoaded(p));
    } catch (e) {
      emit(EditProfileError(e.toString()));
    }
  }

  void saveProfile({
    required String fullName,
    required String phone,
    File? imageFile,
  }) async {
    emit(EditProfileUpdating());
    try {
      await repo.updateProfile(fullName: fullName, phone: phone, imageFile: imageFile);
      emit(EditProfileSuccess());
    } catch (e) {
      emit(EditProfileError(e.toString()));
    }
  }
}
