import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/models/PatientModel.dart';

class PatientCard extends StatelessWidget {
  final PatientModel patient;
  final VoidCallback onViewDetails;

  const PatientCard({super.key, required this.patient, required this.onViewDetails});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200, width: 1.w),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10.r, offset: Offset(0, 4.h))],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26.r,
            backgroundColor: const Color(0xFFEFF6FF),
            backgroundImage: patient.avatarUrl != null && patient.avatarUrl!.isNotEmpty
                ? NetworkImage(patient.avatarUrl!)
                : null,
            child: patient.avatarUrl == null || patient.avatarUrl!.isEmpty
                ? Icon(Icons.person_rounded, color: const Color(0xFF1A56DB), size: 28.r)
                : null,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(patient.fullName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
                SizedBox(height: 4.h),
                if (patient.phone != null)
                  Row(children: [
                    Icon(Icons.phone_outlined, size: 13.r, color: const Color(0xFF64748B)),
                    SizedBox(width: 4.w),
                    Text(patient.phone!, style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B))),
                  ]),
                SizedBox(height: 4.h),
                Row(children: [
                  Icon(Icons.calendar_today_outlined, size: 12.r, color: const Color(0xFF64748B)),
                  SizedBox(width: 4.w),
                  Text(
                    patient.lastVisit != null
                        ? 'Last: ${patient.lastVisit!.split('T').first}'
                        : 'No visits yet',
                    style: TextStyle(fontSize: 11.sp, color: const Color(0xFF94A3B8)),
                  ),
                  SizedBox(width: 12.w),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text('${patient.appointmentsCount} visits',
                        style: TextStyle(fontSize: 10.sp, color: const Color(0xFF1A56DB), fontWeight: FontWeight.bold)),
                  ),
                ]),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          OutlinedButton(
            onPressed: onViewDetails,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF1A56DB)),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
            ),
            child: Text('Details', style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold, color: const Color(0xFF1A56DB))),
          ),
        ],
      ),
    );
  }
}
