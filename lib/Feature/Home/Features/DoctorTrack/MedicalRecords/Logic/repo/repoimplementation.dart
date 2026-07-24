import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/models/MedicalRecordModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/repo/repo.dart';

class MedicalRecordsRepoImplementation implements MedicalRecordsRepo {
  final SupabaseClient supabase;

  MedicalRecordsRepoImplementation({required this.supabase});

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
  Future<List<MedicalRecordModel>> getMedicalRecords() async {
    final doctorId = await _getDoctorId();
    final List response = await supabase
        .from('medical_records')
        .select('*, profiles!patient_id(id, full_name, avatar_url)')
        .eq('doctor_id', doctorId)
        .order('created_at', ascending: false);

    return response
        .map((e) => MedicalRecordModel.fromJson(e))
        .toList();
  }

  @override
  Future<MedicalRecordModel> getMedicalRecord(String recordId) async {
    final Map<String, dynamic> response = await supabase
        .from('medical_records')
        .select('*, profiles!patient_id(id, full_name, avatar_url)')
        .eq('id', recordId)
        .single();
    return MedicalRecordModel.fromJson(response);
  }

  @override
  Future<void> createMedicalRecord(MedicalRecordModel model) async {
    final doctorId = await _getDoctorId();
    final data = model.copyWith(doctorId: doctorId).toJson();
    await supabase.from('medical_records').insert(data);
  }

  @override
  Future<void> updateMedicalRecord(MedicalRecordModel model) async {
    if (model.recordId.isEmpty) return;
    await supabase.from('medical_records').update({
      'diagnosis': model.diagnosis,
      'symptoms': model.symptoms,
      'treatment_plan': model.treatmentPlan,
      'notes': model.notes,
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', model.recordId);
  }

  @override
  Future<void> deleteMedicalRecord(String recordId) async {
    await supabase.from('medical_records').delete().eq('id', recordId);
  }
}
