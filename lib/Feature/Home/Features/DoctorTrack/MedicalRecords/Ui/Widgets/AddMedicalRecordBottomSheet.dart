import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/cubit/medical_records_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/models/MedicalRecordModel.dart';

class AddMedicalRecordBottomSheet extends StatefulWidget {
  final MedicalRecordsCubit cubit;
  final String? initialPatientId;

  const AddMedicalRecordBottomSheet({
    super.key,
    required this.cubit,
    this.initialPatientId,
  });

  @override
  State<AddMedicalRecordBottomSheet> createState() =>
      _AddMedicalRecordBottomSheetState();
}

class _AddMedicalRecordBottomSheetState
    extends State<AddMedicalRecordBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _patientIdController = TextEditingController();
  final _diagnosisController = TextEditingController();
  final _symptomsController = TextEditingController();
  final _treatmentController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialPatientId != null) {
      _patientIdController.text = widget.initialPatientId!;
    }
  }

  @override
  void dispose() {
    _patientIdController.dispose();
    _diagnosisController.dispose();
    _symptomsController.dispose();
    _treatmentController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final record = MedicalRecordModel(
        recordId: '',
        doctorId: '',
        patientId: _patientIdController.text.trim(),
        diagnosis: _diagnosisController.text.trim(),
        symptoms: _symptomsController.text.trim(),
        treatmentPlan: _treatmentController.text.trim(),
        notes: _notesController.text.trim(),
        createdAt: DateTime.now(),
      );
      widget.cubit.createMedicalRecord(record);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Add Medical Record',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                SizedBox(height: 16.h),
                TextFormField(
                  controller: _patientIdController,
                  decoration: InputDecoration(
                    labelText: 'Patient ID',
                    hintText: 'Enter patient UUID',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Patient ID is required' : null,
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: _diagnosisController,
                  decoration: InputDecoration(
                    labelText: 'Diagnosis',
                    hintText: 'e.g. Type 2 Diabetes, Acute Bronchitis',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Diagnosis is required' : null,
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: _symptomsController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: 'Symptoms',
                    hintText: 'Describe patient symptoms',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: _treatmentController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: 'Treatment Plan',
                    hintText: 'Medication, lifestyle changes, follow up...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                TextFormField(
                  controller: _notesController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: 'Additional Notes',
                    hintText: 'Lab results, recommendations...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8B5CF6),
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      'Save Medical Record',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
