import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorClinicModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorProfileModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/repo/repo.dart';

class DoctorProfileRepoImplementation implements DoctorProfileRepo {
  final SupabaseClient supabase;

  DoctorProfileRepoImplementation({required this.supabase});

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
  Future<DoctorProfileModel> getDoctorProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    // Join doctors + profiles + specialties in one query
    final Map<String, dynamic> doctorData = await supabase
        .from('doctors')
        .select('*, profiles!user_id(id, full_name, email, phone, avatar_url, role, profile_completed), specialties(id, name)')
        .eq('user_id', user.id)
        .single();

    // Fetch stats: total + completed appointments
    final List appointments = await supabase
        .from('appointments')
        .select('id, status')
        .eq('doctor_id', doctorData['id'].toString());

    final totalAppts = appointments.length;
    final completedAppts = appointments
        .where((a) => (a['status'] as String?)?.toLowerCase() == 'completed')
        .length;

    // Fetch reviews aggregation
    final List reviews = await supabase
        .from('reviews')
        .select('id, rating')
        .eq('doctor_id', doctorData['id'].toString());

    final totalReviews = reviews.length;
    final avgRating = totalReviews > 0
        ? reviews.fold<double>(0.0, (sum, r) => sum + ((r['rating'] as num?)?.toDouble() ?? 0.0)) / totalReviews
        : 0.0;

    final enriched = {
      ...doctorData,
      'total_appointments': totalAppts,
      'completed_appointments': completedAppts,
      'total_reviews': totalReviews,
      'rating': double.parse(avgRating.toStringAsFixed(1)),
    };

    return DoctorProfileModel.fromJson(enriched);
  }

  @override
  Future<DoctorClinicModel?> getClinicInfo() async {
    final doctorId = await _getDoctorId();
    final data = await supabase
        .from('doctor_clinics')
        .select()
        .eq('doctor_id', doctorId)
        .maybeSingle();

    if (data == null) return null;
    return DoctorClinicModel.fromJson(data);
  }

  @override
  Future<void> updateDoctorProfile(DoctorProfileModel model) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    // Update profiles table
    await supabase.from('profiles').update(model.toProfileJson()).eq('id', user.id);

    // Update doctors table
    if (model.doctorId.isNotEmpty) {
      await supabase.from('doctors').update(model.toDoctorJson()).eq('id', model.doctorId);
    }
  }

  @override
  Future<void> updateClinicInfo(DoctorClinicModel model) async {
    final doctorId = await _getDoctorId();
    final data = model.toJson();
    data['doctor_id'] = doctorId;

    if (model.clinicId.isNotEmpty) {
      await supabase.from('doctor_clinics').update(data).eq('id', model.clinicId);
    } else {
      await supabase.from('doctor_clinics').insert(data);
    }
  }

  @override
  Future<String> uploadAvatar(File image) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    final path = 'avatars/${user.id}_${DateTime.now().millisecondsSinceEpoch}.jpg';
    await supabase.storage.from('avatars').upload(path, image, fileOptions: const FileOptions(upsert: true));
    final url = supabase.storage.from('avatars').getPublicUrl(path);

    // Update profile avatar_url
    await supabase.from('profiles').update({'avatar_url': url, 'updated_at': DateTime.now().toIso8601String()}).eq('id', user.id);

    return url;
  }

  @override
  Future<void> changePassword(String currentPassword, String newPassword) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    // Re-authenticate by signing in with current password
    await supabase.auth.signInWithPassword(
      email: user.email ?? '',
      password: currentPassword,
    );

    // Update password
    await supabase.auth.updateUser(UserAttributes(password: newPassword));
  }
}
