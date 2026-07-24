import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';

abstract class FavoritesRepo {
  Future<List<PatientDoctorModel>> getFavoriteDoctors();
  Future<bool> isFavorite(String doctorId);
  Future<void> toggleFavorite(String doctorId);
}
