import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorClinicModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorProfileModel.dart';

abstract class DoctorProfileState {}

class DoctorProfileInitial extends DoctorProfileState {}

class DoctorProfileLoading extends DoctorProfileState {}

class DoctorProfileLoaded extends DoctorProfileState {
  final DoctorProfileModel profile;
  final DoctorClinicModel? clinic;

  DoctorProfileLoaded({required this.profile, this.clinic});
}

class DoctorProfileUpdating extends DoctorProfileState {}

class DoctorProfileUpdated extends DoctorProfileState {}

class DoctorProfileError extends DoctorProfileState {
  final String message;
  DoctorProfileError({required this.message});
}

class AvatarUploading extends DoctorProfileState {}

class AvatarUploaded extends DoctorProfileState {
  final String avatarUrl;
  AvatarUploaded({required this.avatarUrl});
}
