import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/Logic/repo/favorites_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';

class FavoritesRepoImplementation implements FavoritesRepo {
  final SupabaseClient supabase;

  FavoritesRepoImplementation({required this.supabase});

  static const String _favKey = 'patient_favorite_doctors';

  @override
  Future<List<PatientDoctorModel>> getFavoriteDoctors() async {
    final user = supabase.auth.currentUser;
    if (user != null) {
      try {
        final response = await supabase
            .from('favorites')
            .select('doctor_id, doctors(*, profiles!user_id(id, full_name, email, phone, avatar_url), specialties(id, name), doctor_clinics(*))')
            .eq('patient_id', user.id);

        if (response is List && response.isNotEmpty) {
          return response
              .where((e) => e['doctors'] != null)
              .map((e) => PatientDoctorModel.fromJson(e['doctors'] as Map<String, dynamic>))
              .toList();
        }
      } catch (_) {}
    }

    // Local fallback
    final prefs = await SharedPreferences.getInstance();
    final favIds = prefs.getStringList(_favKey) ?? [];
    if (favIds.isEmpty) return [];

    try {
      final response = await supabase
          .from('doctors')
          .select('*, profiles!user_id(id, full_name, email, phone, avatar_url), specialties(id, name), doctor_clinics(*)')
          .inFilter('id', favIds);

      if (response is List) {
        return response.map((e) => PatientDoctorModel.fromJson(e)).toList();
      }
    } catch (_) {}

    return [];
  }

  @override
  Future<bool> isFavorite(String doctorId) async {
    final user = supabase.auth.currentUser;
    if (user != null) {
      try {
        final res = await supabase
            .from('favorites')
            .select('id')
            .eq('patient_id', user.id)
            .eq('doctor_id', doctorId)
            .maybeSingle();
        if (res != null) return true;
      } catch (_) {}
    }

    final prefs = await SharedPreferences.getInstance();
    final favIds = prefs.getStringList(_favKey) ?? [];
    return favIds.contains(doctorId);
  }

  @override
  Future<void> toggleFavorite(String doctorId) async {
    final user = supabase.auth.currentUser;
    final currentlyFav = await isFavorite(doctorId);

    if (user != null) {
      try {
        if (currentlyFav) {
          await supabase.from('favorites').delete().eq('patient_id', user.id).eq('doctor_id', doctorId);
        } else {
          await supabase.from('favorites').insert({'patient_id': user.id, 'doctor_id': doctorId});
        }
      } catch (_) {}
    }

    final prefs = await SharedPreferences.getInstance();
    List<String> favIds = prefs.getStringList(_favKey) ?? [];
    if (currentlyFav) {
      favIds.remove(doctorId);
    } else {
      favIds.add(doctorId);
    }
    await prefs.setStringList(_favKey, favIds);
  }
}
