import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/utils/Style/AppColors.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/cubit/doctor_dashboard_cubit.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class DashboardError extends StatelessWidget {
  final String errMessage;

  const DashboardError({super.key, required this.errMessage});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: const BoxDecoration(
                color: Color(0xFFFEF2F2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: 48.r,
                color: ModernClinicalColors.error,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              s.errorLoadingDashboard,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF0F172A),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              errMessage,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B)),
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: () {
                context.read<DoctorDashboardCubit>().refreshDashboard();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ModernClinicalColors.primary,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              icon: Icon(
                Icons.refresh_rounded,
                size: 20.r,
                color: Colors.white,
              ),
              label: Text(
                s.retry,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
