import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/utils/Style/AppColors.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/models/DoctorDashboardModel.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class DashboardHeader extends StatelessWidget {
  final DoctorDashboardModel dashboard;

  const DashboardHeader({super.key, required this.dashboard});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [ModernClinicalColors.primary, Color(0xFF4F46E5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: ModernClinicalColors.primary.withOpacity(0.25),
            blurRadius: 15.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar
              Container(
                width: 65.r,
                height: 65.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.5.w),
                  image:
                      dashboard.avatarUrl != null &&
                          dashboard.avatarUrl!.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(dashboard.avatarUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child:
                    dashboard.avatarUrl == null || dashboard.avatarUrl!.isEmpty
                    ? Icon(
                        Icons.person_rounded,
                        size: 38.r,
                        color: Colors.white,
                      )
                    : null,
              ),
              SizedBox(width: 16.w),
              // Doctor Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.welcomeBack,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      dashboard.doctorName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        dashboard.specialty,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Divider(color: Colors.white.withOpacity(0.2), height: 1.h),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetricChip(
                icon: Icons.star_rounded,
                iconColor: Colors.amber,
                text:
                    '${dashboard.rating.toStringAsFixed(1)} (${s.ratingLabel})',
              ),
              _buildMetricChip(
                icon: Icons.rate_review_rounded,
                iconColor: Colors.lightBlueAccent,
                text: s.reviewsCount(dashboard.totalReviews),
              ),
              _buildMetricChip(
                icon: Icons.work_history_rounded,
                iconColor: Colors.greenAccent,
                text: s.yearsExperience(dashboard.experienceYears),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricChip({
    required IconData icon,
    required Color iconColor,
    required String text,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18.r, color: iconColor),
        SizedBox(width: 4.w),
        Text(
          text,
          style: TextStyle(
            color: Colors.white.withOpacity(0.95),
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
