import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionMedicineModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/repo/repo.dart';

class ElectronicPrescriptionRepoImplementation implements ElectronicPrescriptionRepo {
  final SupabaseClient supabase;

  ElectronicPrescriptionRepoImplementation({required this.supabase});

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
  Future<List<PrescriptionModel>> getPrescriptions() async {
    final doctorId = await _getDoctorId();
    final List response = await supabase
        .from('prescriptions')
        .select('*, profiles!patient_id(id, full_name, avatar_url), prescription_items(*)')
        .eq('doctor_id', doctorId)
        .order('created_at', ascending: false);

    return response
        .map((e) => PrescriptionModel.fromJson(e))
        .toList();
  }

  @override
  Future<PrescriptionModel> getPrescription(String id) async {
    final Map<String, dynamic> response = await supabase
        .from('prescriptions')
        .select('*, profiles!patient_id(id, full_name, avatar_url), prescription_items(*)')
        .eq('id', id)
        .single();

    return PrescriptionModel.fromJson(response);
  }

  @override
  Future<void> createPrescription(PrescriptionModel prescription) async {
    final doctorId = await _getDoctorId();
    final data = prescription.copyWith(doctorId: doctorId).toJson();
    final inserted = await supabase
        .from('prescriptions')
        .insert(data)
        .select()
        .single();

    final newPrescriptionId = inserted['id'].toString();

    if (prescription.medicines.isNotEmpty) {
      final items = prescription.medicines.map((m) {
        final map = m.toJson();
        map['prescription_id'] = newPrescriptionId;
        return map;
      }).toList();

      await supabase.from('prescription_items').insert(items);
    }
  }

  @override
  Future<void> updatePrescription(PrescriptionModel prescription) async {
    if (prescription.prescriptionId.isEmpty) return;
    await supabase.from('prescriptions').update({
      'notes': prescription.notes,
      'status': prescription.status,
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', prescription.prescriptionId);
  }

  @override
  Future<void> deletePrescription(String id) async {
    await supabase.from('prescription_items').delete().eq('prescription_id', id);
    await supabase.from('prescriptions').delete().eq('id', id);
  }

  @override
  Future<void> addMedicine(String prescriptionId, PrescriptionMedicineModel medicine) async {
    final data = medicine.toJson();
    data['prescription_id'] = prescriptionId;
    await supabase.from('prescription_items').insert(data);
  }

  @override
  Future<void> removeMedicine(String medicineId) async {
    await supabase.from('prescription_items').delete().eq('id', medicineId);
  }
}
