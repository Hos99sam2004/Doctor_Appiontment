import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/models/DoctorDashboardModel.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class StatisticsCards extends StatelessWidget {
  final DoctorDashboardModel dashboard;

  const StatisticsCards({super.key, required this.dashboard});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final stats = [
      _StatData(
        title: s.todayAppointments,
        value: dashboard.todayAppointments.toString(),
        icon: Icons.calendar_today_rounded,
        color: const Color(0xFF1A56DB),
        bgColor: const Color(0xFFEFF6FF),
      ),
      _StatData(
        title: s.upcoming,
        value: dashboard.upcomingAppointments.toString(),
        icon: Icons.event_available_rounded,
        color: const Color(0xFF0EA5E9),
        bgColor: const Color(0xFFF0F9FF),
      ),
      _StatData(
        title: s.completed,
        value: dashboard.completedAppointments.toString(),
        icon: Icons.check_circle_rounded,
        color: const Color(0xFF10B981),
        bgColor: const Color(0xFFECFDF5),
      ),
      _StatData(
        title: s.notifications,
        value: dashboard.notificationsCount.toString(),
        icon: Icons.notifications_rounded,
        color: const Color(0xFFF59E0B),
        bgColor: const Color(0xFFFFFBEB),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14.w,
        mainAxisSpacing: 14.h,
        childAspectRatio: 1.4,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.grey.shade200, width: 1.w),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      color: stat.bgColor,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(stat.icon, color: stat.color, size: 22.r),
                  ),
                  Text(
                    stat.value,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              Text(
                stat.title,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatData {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final Color bgColor;

  const _StatData({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.bgColor,
  });
}
