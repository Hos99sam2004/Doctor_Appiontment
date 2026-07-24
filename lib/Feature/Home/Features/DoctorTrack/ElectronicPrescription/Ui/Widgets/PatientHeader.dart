import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PatientHeader extends StatelessWidget {
  final String patientName;
  final String? patientAvatar;
  final String? date;
  final String status;

  const PatientHeader({
    super.key,
    required this.patientName,
    this.patientAvatar,
    this.date,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26.r,
            backgroundColor: const Color(0xFFEFF6FF),
            backgroundImage: patientAvatar != null && patientAvatar!.isNotEmpty
                ? NetworkImage(patientAvatar!)
                : null,
            child: patientAvatar == null || patientAvatar!.isEmpty
                ? Icon(Icons.person_rounded, color: const Color(0xFF1A56DB), size: 28.r)
                : null,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patientName,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                SizedBox(height: 4.h),
                if (date != null)
                  Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 12.r, color: const Color(0xFF64748B)),
                      SizedBox(width: 4.w),
                      Text(date!, style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B))),
                    ],
                  ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: status.toLowerCase() == 'active'
                  ? const Color(0xFFECFDF5)
                  : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              status.toUpperCase(),
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.bold,
                color: status.toLowerCase() == 'active'
                    ? const Color(0xFF10B981)
                    : const Color(0xFF64748B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
