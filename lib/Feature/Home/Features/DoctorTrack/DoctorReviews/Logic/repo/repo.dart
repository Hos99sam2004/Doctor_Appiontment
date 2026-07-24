import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/models/ReviewModel.dart';

abstract class DoctorReviewsRepo {
  Future<List<ReviewModel>> getReviews();
  Future<void> refreshReviews();
}
