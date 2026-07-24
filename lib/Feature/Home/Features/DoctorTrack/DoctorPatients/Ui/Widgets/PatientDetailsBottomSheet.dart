import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/cubit/doctor_patients_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/cubit/doctor_patients_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/models/PatientDetailsModel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientDetailsBottomSheet extends StatelessWidget {
  final String patientId;

  const PatientDetailsBottomSheet({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorPatientsCubit, DoctorPatientsState>(
      builder: (context, state) {
        if (state is PatientDetailsLoading) {
          return Container(
            height: 200.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            ),
            child: const Center(child: CircularProgressIndicator()),
          );
        }
        if (state is PatientDetailsLoaded) {
          return _DetailsContent(details: state.details);
        }
        return Container(
          height: 120.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Center(
            child: Text('Unable to load details', style: TextStyle(fontSize: 14.sp, color: const Color(0xFF64748B))),
          ),
        );
      },
    );
  }
}

class _DetailsContent extends StatelessWidget {
  final PatientDetailsModel details;
  const _DetailsContent({required this.details});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 32.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w, height: 4.h,
                decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2.r)),
              ),
            ),
            SizedBox(height: 20.h),
            // Header
            Row(children: [
              CircleAvatar(
                radius: 32.r,
                backgroundColor: const Color(0xFFEFF6FF),
                backgroundImage: details.avatarUrl != null && details.avatarUrl!.isNotEmpty
                    ? NetworkImage(details.avatarUrl!)
                    : null,
                child: details.avatarUrl == null || details.avatarUrl!.isEmpty
                    ? Icon(Icons.person_rounded, color: const Color(0xFF1A56DB), size: 34.r)
                    : null,
              ),
              SizedBox(width: 14.w),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(details.fullName, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
                if (details.phone != null) Text(details.phone!, style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B))),
                if (details.email != null) Text(details.email!, style: TextStyle(fontSize: 12.sp, color: const Color(0xFF94A3B8))),
              ])),
            ]),
            SizedBox(height: 20.h),
            Divider(color: Colors.grey.shade200),
            SizedBox(height: 16.h),
            // Stats
            Row(children: [
              Expanded(child: _MiniStat(label: 'Visits', value: details.appointmentsCount.toString(), color: const Color(0xFF1A56DB))),
              Expanded(child: _MiniStat(label: 'Completed', value: details.completedAppointments.toString(), color: const Color(0xFF10B981))),
              Expanded(child: _MiniStat(label: 'Cancelled', value: details.cancelledAppointments.toString(), color: const Color(0xFFEF4444))),
              Expanded(child: _MiniStat(label: 'Records', value: details.medicalRecordsCount.toString(), color: const Color(0xFF8B5CF6))),
            ]),
            SizedBox(height: 20.h),
            if (details.lastVisit != null)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(12.r)),
                child: Row(children: [
                  Icon(Icons.calendar_today_rounded, size: 16.r, color: const Color(0xFF64748B)),
                  SizedBox(width: 8.w),
                  Text('Last Visit: ${details.lastVisit!.split("T").first}',
                      style: TextStyle(fontSize: 13.sp, color: const Color(0xFF334155), fontWeight: FontWeight.w500)),
                ]),
              ),
            SizedBox(height: 20.h),
            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.assignment_outlined, size: 18.r, color: const Color(0xFF8B5CF6)),
                  label: Text('Medical Record', style: TextStyle(fontSize: 12.sp, color: const Color(0xFF8B5CF6))),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF8B5CF6)),
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.history_rounded, size: 18.r, color: Colors.white),
                  label: Text('Appt. History', style: TextStyle(fontSize: 12.sp, color: Colors.white, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A56DB),
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                  ),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MiniStat({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(value, style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: color)),
      SizedBox(height: 2.h),
      Text(label, style: TextStyle(fontSize: 10.sp, color: const Color(0xFF64748B))),
    ]);
  }
}
