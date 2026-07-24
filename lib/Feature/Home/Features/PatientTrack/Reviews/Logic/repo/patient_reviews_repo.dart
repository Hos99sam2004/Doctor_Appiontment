import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/models/ReviewModel.dart';

abstract class PatientReviewsRepo {
  Future<List<ReviewModel>> getDoctorReviews(String doctorId);
  Future<void> submitReview({
    required String doctorId,
    required double rating,
    required String comment,
  });
}
