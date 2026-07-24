import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/models/ReviewModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/repo/repo.dart';

class DoctorReviewsRepoImplementation implements DoctorReviewsRepo {
  final SupabaseClient supabase;

  DoctorReviewsRepoImplementation({required this.supabase});

  Future<String> _getDoctorId() async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');
    final doc = await supabase
        .from('doctors')
        .select('id')
        .eq('user_id', user.id)
        .maybeSingle();
    return doc?['id']?.toString() ?? user.id;
  }

  @override
  Future<List<ReviewModel>> getReviews() async {
    final doctorId = await _getDoctorId();
    final List response = await supabase
        .from('reviews')
        .select('*, profiles!patient_id(id, full_name, avatar_url)')
        .eq('doctor_id', doctorId)
        .order('created_at', ascending: false);

    return response
        .map((e) => ReviewModel.fromJson(e))
        .toList();
  }

  @override
  Future<void> refreshReviews() async {
    await getReviews();
  }
}
