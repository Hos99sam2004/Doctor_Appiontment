import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/cubit/doctor_reviews_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/models/ReviewModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/repo/repo.dart';

class DoctorReviewsCubit extends Cubit<DoctorReviewsState> {
  final DoctorReviewsRepo repo;
  List<ReviewModel> _allReviews = [];
  int _currentFilter = 0;

  DoctorReviewsCubit(this.repo) : super(DoctorReviewsInitial());

  Future<void> getReviews() async {
    emit(DoctorReviewsLoading());
    try {
      _allReviews = await repo.getReviews();
      _emitLoadedState();
    } catch (e) {
      emit(DoctorReviewsError(message: e.toString()));
    }
  }

  Future<void> refreshReviews() async {
    await getReviews();
  }

  void filterByRating(int stars) {
    _currentFilter = stars;
    _emitLoadedState();
  }

  void _emitLoadedState() {
    final total = _allReviews.length;
    double sum = 0;
    final Map<int, int> distribution = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};

    for (final r in _allReviews) {
      sum += r.rating;
      final star = r.rating.round().clamp(1, 5);
      distribution[star] = (distribution[star] ?? 0) + 1;
    }

    final avg = total > 0 ? (sum / total) : 0.0;

    final filtered = _currentFilter == 0
        ? _allReviews
        : _allReviews.where((r) => r.rating.round() == _currentFilter).toList();

    emit(DoctorReviewsLoaded(
      reviews: _allReviews,
      filteredReviews: filtered,
      averageRating: avg,
      totalReviews: total,
      ratingDistribution: distribution,
      selectedFilter: _currentFilter,
    ));
  }
}
