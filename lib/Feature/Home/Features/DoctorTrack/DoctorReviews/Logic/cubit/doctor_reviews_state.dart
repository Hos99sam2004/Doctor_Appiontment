import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/models/ReviewModel.dart';

abstract class DoctorReviewsState {}

class DoctorReviewsInitial extends DoctorReviewsState {}

class DoctorReviewsLoading extends DoctorReviewsState {}

class DoctorReviewsLoaded extends DoctorReviewsState {
  final List<ReviewModel> reviews;
  final List<ReviewModel> filteredReviews;
  final double averageRating;
  final int totalReviews;
  final Map<int, int> ratingDistribution; // 5: 12, 4: 5, ...
  final int selectedFilter; // 0 = All, 5, 4, 3, 2, 1

  DoctorReviewsLoaded({
    required this.reviews,
    required this.filteredReviews,
    required this.averageRating,
    required this.totalReviews,
    required this.ratingDistribution,
    required this.selectedFilter,
  });
}

class DoctorReviewsError extends DoctorReviewsState {
  final String message;
  DoctorReviewsError({required this.message});
}
