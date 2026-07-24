import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/Logic/cubit/patient_favorites_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/Logic/repo/favorites_repo.dart';

class PatientFavoritesCubit extends Cubit<PatientFavoritesState> {
  final FavoritesRepo repo;

  PatientFavoritesCubit(this.repo) : super(PatientFavoritesInitial());

  void loadFavorites() async {
    emit(PatientFavoritesLoading());
    try {
      final favs = await repo.getFavoriteDoctors();
      emit(PatientFavoritesLoaded(favs));
    } catch (e) {
      emit(PatientFavoritesError(e.toString()));
    }
  }

  void toggleFavorite(String doctorId) async {
    try {
      await repo.toggleFavorite(doctorId);
      loadFavorites();
    } catch (e) {
      emit(PatientFavoritesError(e.toString()));
    }
  }
}
