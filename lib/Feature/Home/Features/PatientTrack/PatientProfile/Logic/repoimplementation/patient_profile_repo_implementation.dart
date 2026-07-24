import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/Logic/repo/patient_profile_repo.dart';

class PatientProfileRepoImplementation implements PatientProfileRepo {
  final SupabaseClient supabase;

  PatientProfileRepoImplementation({required this.supabase});

  @override
  Future<Map<String, dynamic>> getPatientProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) return {};

    try {
      final response = await supabase
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();

      return response;
    } catch (_) {}
    return {
      'full_name': user.userMetadata?['full_name'] ?? user.email?.split('@').first ?? 'Patient',
      'email': user.email ?? '',
      'avatar_url': user.userMetadata?['avatar_url'],
    };
  }

  @override
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }
}
