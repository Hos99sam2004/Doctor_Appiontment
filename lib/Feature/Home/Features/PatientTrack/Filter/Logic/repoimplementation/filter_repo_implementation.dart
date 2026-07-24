import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/models/FilterOptionsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/repo/filter_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';

class FilterRepoImplementation implements FilterRepo {
  final SupabaseClient supabase;

  FilterRepoImplementation({required this.supabase});

  @override
  Future<List<PatientDoctorModel>> applyFilter(FilterOptionsModel options) async {
    try {
      var query = supabase
          .from('doctors')
          .select('*, profiles!user_id(id, full_name, email, phone, avatar_url), specialties(id, name), doctor_clinics(*)');

      if (options.specialtyId != null && options.specialtyId!.isNotEmpty && options.specialtyId != 'all') {
        query = query.eq('specialty_id', options.specialtyId!);
      }

      if (options.minRating > 0.0) {
        query = query.gte('rating', options.minRating);
      }

      if (options.maxPrice < 1000.0) {
        query = query.lte('consultation_fee', options.maxPrice);
      }

      final response = await query.order('rating', ascending: false);

      if (response is List) {
        return response
            .map((e) => PatientDoctorModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (_) {}
    return [];
  }
}
