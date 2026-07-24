import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/models/MedicalRecordModel.dart';

class MedicalRecordCard extends StatelessWidget {
  final MedicalRecordModel record;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const MedicalRecordCard({
    super.key,
    required this.record,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = record.createdAt != null
        ? '${record.createdAt!.year}-${record.createdAt!.month.toString().padLeft(2, '0')}-${record.createdAt!.day.toString().padLeft(2, '0')}'
        : 'Recent';

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200, width: 1.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22.r,
                backgroundColor: const Color(0xFFF5F3FF),
                backgroundImage: record.patientAvatar != null && record.patientAvatar!.isNotEmpty
                    ? NetworkImage(record.patientAvatar!)
                    : null,
                child: record.patientAvatar == null || record.patientAvatar!.isEmpty
                    ? Icon(Icons.person_rounded, color: const Color(0xFF8B5CF6), size: 24.r)
                    : null,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.patientName ?? 'Patient',
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined, size: 12.r, color: const Color(0xFF94A3B8)),
                        SizedBox(width: 4.w),
                        Text(
                          dateStr,
                          style: TextStyle(fontSize: 11.sp, color: const Color(0xFF94A3B8)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onDelete,
                icon: Icon(Icons.delete_outline_rounded, color: const Color(0xFFEF4444), size: 20.r),
                tooltip: 'Delete',
              ),
            ],
          ),
          if (record.diagnosis != null && record.diagnosis!.isNotEmpty) ...[
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F3FF),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.medical_information_outlined, size: 14.r, color: const Color(0xFF8B5CF6)),
                  SizedBox(width: 6.w),
                  Flexible(
                    child: Text(
                      'Diagnosis: ${record.diagnosis}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF8B5CF6),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (record.symptoms != null && record.symptoms!.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Text(
              'Symptoms: ${record.symptoms}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12.sp, color: const Color(0xFF475569)),
            ),
          ],
          if (record.treatmentPlan != null && record.treatmentPlan!.isNotEmpty) ...[
            SizedBox(height: 6.h),
            Text(
              'Treatment: ${record.treatmentPlan}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B)),
            ),
          ],
          SizedBox(height: 12.h),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onTap,
              icon: Icon(Icons.arrow_forward_rounded, size: 16.r, color: const Color(0xFF8B5CF6)),
              label: Text('View Record Details',
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: const Color(0xFF8B5CF6))),
            ),
          ),
        ],
      ),
    );
  }
}
