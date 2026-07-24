import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/models/ReviewModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/Logic/repo/patient_reviews_repo.dart';

class PatientReviewsRepoImplementation implements PatientReviewsRepo {
  final SupabaseClient supabase;

  PatientReviewsRepoImplementation({required this.supabase});

  @override
  Future<List<ReviewModel>> getDoctorReviews(String doctorId) async {
    try {
      final List response = await supabase
          .from('reviews')
          .select('*, profiles!patient_id(id, full_name, avatar_url)')
          .eq('doctor_id', doctorId)
          .order('created_at', ascending: false);

      return response.map((e) => ReviewModel.fromJson(e)).toList();
    } catch (_) {}
    return [];
  }

  @override
  Future<void> submitReview({
    required String doctorId,
    required double rating,
    required String comment,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    await supabase.from('reviews').insert({
      'patient_id': user.id,
      'doctor_id': doctorId,
      'rating': rating,
      'comment': comment,
      'created_at': DateTime.now().toIso8601String(),
    });
  }
}
