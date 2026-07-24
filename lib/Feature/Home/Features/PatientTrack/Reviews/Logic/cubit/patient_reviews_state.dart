import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/models/ReviewModel.dart';

abstract class PatientReviewsState {}

class PatientReviewsInitial extends PatientReviewsState {}

class PatientReviewsLoading extends PatientReviewsState {}

class PatientReviewsLoaded extends PatientReviewsState {
  final List<ReviewModel> reviews;
  PatientReviewsLoaded(this.reviews);
}

class PatientReviewSubmitting extends PatientReviewsState {}

class PatientReviewSuccess extends PatientReviewsState {}

class PatientReviewsError extends PatientReviewsState {
  final String message;
  PatientReviewsError(this.message);
}
