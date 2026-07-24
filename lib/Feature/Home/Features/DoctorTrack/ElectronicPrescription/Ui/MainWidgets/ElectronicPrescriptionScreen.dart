import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/cubit/electronic_prescription_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/cubit/electronic_prescription_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionMedicineModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Ui/Widgets/MedicineBottomSheet.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Ui/Widgets/MedicineCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Ui/Widgets/PatientHeader.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Ui/Widgets/PrescriptionLoading.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Ui/Widgets/PrescriptionNotes.dart';

class ElectronicPrescriptionScreen extends StatefulWidget {
  final String? appointmentId;
  final String? patientId;
  final String? patientName;

  const ElectronicPrescriptionScreen({
    super.key,
    this.appointmentId,
    this.patientId,
    this.patientName,
  });

  @override
  State<ElectronicPrescriptionScreen> createState() => _ElectronicPrescriptionScreenState();
}

class _ElectronicPrescriptionScreenState extends State<ElectronicPrescriptionScreen> {
  final List<PrescriptionMedicineModel> _medicines = [];
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _openAddMedicineSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MedicineBottomSheet(
        onAdd: (medicine) {
          setState(() {
            _medicines.add(medicine);
          });
        },
      ),
    );
  }

  void _savePrescription(BuildContext context) {
    if (_medicines.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one medicine')),
      );
      return;
    }

    final prescription = PrescriptionModel(
      prescriptionId: '',
      appointmentId: widget.appointmentId ?? '',
      patientId: widget.patientId ?? '',
      doctorId: '',
      notes: _notesController.text.trim(),
      status: 'active',
      medicines: _medicines,
    );

    context.read<ElectronicPrescriptionCubit>().createPrescription(prescription);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ElectronicPrescriptionCubit>(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: Text(
            'Electronic Prescription',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0F172A),
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
        ),
        body: BlocConsumer<ElectronicPrescriptionCubit, ElectronicPrescriptionState>(
          listener: (context, state) {
            if (state is ElectronicPrescriptionSaved) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Prescription saved successfully!')),
              );
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            if (state is ElectronicPrescriptionSaving) {
              return const PrescriptionLoading();
            }

            return SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PatientHeader(
                      patientName: widget.patientName ?? 'Select Patient',
                      date: DateTime.now().toString().split(' ').first,
                      status: 'active',
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Prescribed Medicines (${_medicines.length})',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF0F172A),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => _openAddMedicineSheet(context),
                          icon: Icon(Icons.add_circle_outline_rounded, size: 18.r, color: const Color(0xFF1A56DB)),
                          label: Text(
                            'Add Medicine',
                            style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold, color: const Color(0xFF1A56DB)),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    if (_medicines.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(24.r),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.medication_outlined, size: 40.r, color: Colors.grey.shade400),
                            SizedBox(height: 8.h),
                            Text(
                              'No medicines added yet',
                              style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B)),
                            ),
                          ],
                        ),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _medicines.length,
                        separatorBuilder: (_, __) => SizedBox(height: 10.h),
                        itemBuilder: (context, index) {
                          return MedicineCard(
                            medicine: _medicines[index],
                            onRemove: () {
                              setState(() {
                                _medicines.removeAt(index);
                              });
                            },
                          );
                        },
                      ),
                    SizedBox(height: 20.h),
                    PrescriptionNotes(controller: _notesController),
                    SizedBox(height: 24.h),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _savePrescription(context),
                        icon: Icon(Icons.send_rounded, size: 20.r, color: Colors.white),
                        label: Text(
                          'Save & Issue Prescription',
                          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A56DB),
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
