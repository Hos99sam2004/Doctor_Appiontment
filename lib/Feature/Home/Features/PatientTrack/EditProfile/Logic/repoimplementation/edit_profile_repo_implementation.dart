import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/Logic/repo/edit_profile_repo.dart';

class EditProfileRepoImplementation implements EditProfileRepo {
  final SupabaseClient supabase;

  EditProfileRepoImplementation({required this.supabase});

  @override
  Future<Map<String, dynamic>> getCurrentProfile() async {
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
    return {};
  }

  @override
  Future<void> updateProfile({
    required String fullName,
    required String phone,
    File? imageFile,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    String? avatarUrl;

    if (imageFile != null) {
      final ext = imageFile.path.split('.').last;
      final fileName = 'User_Image/${user.id}.$ext';
      await supabase.storage.from('Avatar_url').upload(
        fileName,
        imageFile,
        fileOptions: const FileOptions(upsert: true),
      );
      avatarUrl = supabase.storage.from('Avatar_url').getPublicUrl(fileName);
    }

    final updateData = <String, dynamic>{
      'full_name': fullName,
      'phone': phone,
      'updated_at': DateTime.now().toIso8601String(),
    };

    if (avatarUrl != null) {
      updateData['avatar_url'] = avatarUrl;
    }

    await supabase.from('profiles').update(updateData).eq('id', user.id);
  }
}
