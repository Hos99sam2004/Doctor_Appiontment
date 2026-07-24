import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/Logic/cubit/patient_reviews_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/Logic/repo/patient_reviews_repo.dart';

class PatientReviewsCubit extends Cubit<PatientReviewsState> {
  final PatientReviewsRepo repo;

  PatientReviewsCubit(this.repo) : super(PatientReviewsInitial());

  void loadReviews(String doctorId) async {
    emit(PatientReviewsLoading());
    try {
      final reviews = await repo.getDoctorReviews(doctorId);
      emit(PatientReviewsLoaded(reviews));
    } catch (e) {
      emit(PatientReviewsError(e.toString()));
    }
  }

  void submitReview({
    required String doctorId,
    required double rating,
    required String comment,
  }) async {
    emit(PatientReviewSubmitting());
    try {
      await repo.submitReview(doctorId: doctorId, rating: rating, comment: comment);
      emit(PatientReviewSuccess());
    } catch (e) {
      emit(PatientReviewsError(e.toString()));
    }
  }
}
