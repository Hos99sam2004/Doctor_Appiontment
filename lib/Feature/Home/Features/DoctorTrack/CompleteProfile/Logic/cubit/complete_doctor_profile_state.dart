part of 'complete_doctor_profile_cubit.dart';

@immutable
sealed class CompleteDoctorProfileState {}

final class CompleteDoctorProfileInitial extends CompleteDoctorProfileState {}

final class ChangeIndex extends CompleteDoctorProfileState {}

final class AuthChangeValidateMode extends CompleteDoctorProfileState {}

// حالات جلب الداتا
class CompleteProfileLoading extends CompleteDoctorProfileState {}

class CompleteProfileSuccess extends CompleteDoctorProfileState {
  final Map<String, dynamic> profile;
  CompleteProfileSuccess({required this.profile});
}

class CompleteProfileFailure extends CompleteDoctorProfileState {
  final String errMessage;
  CompleteProfileFailure({required this.errMessage});
}

// حالات رفع الصورة
class CompleteProfileUploadAvatarLoading extends CompleteDoctorProfileState {}

class CompleteProfileUploadAvatarSuccess extends CompleteDoctorProfileState {
  final String publicUrl;
  CompleteProfileUploadAvatarSuccess(this.publicUrl);
}

class CompleteProfileUploadAvatarError extends CompleteDoctorProfileState {
  final String errMessage;
  CompleteProfileUploadAvatarError(this.errMessage);
}

class SpecializationsLoading extends CompleteDoctorProfileState {}

class SpecializationsSuccess extends CompleteDoctorProfileState {
  final List<SpecialtyModel> specialties;
  SpecializationsSuccess({required this.specialties});
}

class SpecializationsFailure extends CompleteDoctorProfileState {
  final String errMessage;
  SpecializationsFailure({required this.errMessage});
}

class finalCompleteProfileLoading extends CompleteDoctorProfileState {}

class finalCompleteProfileSuccess extends CompleteDoctorProfileState {
  final String doctorId;

  finalCompleteProfileSuccess(this.doctorId);
}

class finalCompleteProfileError extends CompleteDoctorProfileState {
  final String message;

  finalCompleteProfileError(this.message);
}

class DocumentsUpdated extends CompleteDoctorProfileState {}
