import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorProfileModel.dart';

class StatisticsCard extends StatelessWidget {
  final DoctorProfileModel profile;

  const StatisticsCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bar_chart_rounded, size: 20.r, color: const Color(0xFF1A56DB)),
              SizedBox(width: 8.w),
              Text('Statistics', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp)),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              _StatItem(
                icon: Icons.star_rounded,
                color: const Color(0xFFFBBF24),
                value: profile.rating.toStringAsFixed(1),
                label: 'Rating',
              ),
              SizedBox(width: 10.w),
              _StatItem(
                icon: Icons.reviews_outlined,
                color: const Color(0xFF8B5CF6),
                value: '${profile.totalReviews}',
                label: 'Reviews',
              ),
              SizedBox(width: 10.w),
              _StatItem(
                icon: Icons.calendar_month_rounded,
                color: const Color(0xFF1A56DB),
                value: '${profile.totalAppointments}',
                label: 'Appointments',
              ),
              SizedBox(width: 10.w),
              _StatItem(
                icon: Icons.check_circle_outline_rounded,
                color: const Color(0xFF10B981),
                value: '${profile.completedAppointments}',
                label: 'Completed',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String label;

  const _StatItem({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withOpacity(0.2), width: 1),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22.r),
            SizedBox(height: 6.h),
            Text(
              value,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp, color: color),
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              style: TextStyle(fontSize: 9.sp, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
