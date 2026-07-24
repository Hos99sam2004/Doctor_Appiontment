import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Core/utils/Style/AppColors.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/cubit/doctor_dashboard_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/cubit/doctor_dashboard_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Ui/Widgets/DashboardError.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Ui/Widgets/DashboardHeader.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Ui/Widgets/DashboardLoading.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Ui/Widgets/QuickActions.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Ui/Widgets/StatisticsCards.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Ui/Widgets/TodayAppointments.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class DoctorDashboard extends StatelessWidget {
  const DoctorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<DoctorDashboardCubit>()..getDashboard(),
      child: Scaffold(
        backgroundColor: ModernClinicalColors.background,
        appBar: AppBar(
          title: Text(
            S.of(context).doctorDashboardTitle,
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
          leading: IconButton(
            onPressed: () => context.push(Routes.doctorProfile),
            icon: Icon(
              Icons.account_circle_outlined,
              color: const Color(0xFF0F172A),
              size: 26.r,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () => context.push(Routes.notifications),
              icon: Icon(
                Icons.notifications_none_rounded,
                color: const Color(0xFF0F172A),
                size: 24.r,
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
        body: SafeArea(
          child: BlocBuilder<DoctorDashboardCubit, DoctorDashboardState>(
            builder: (context, state) {
              if (state is DoctorDashboardLoading ||
                  state is DoctorDashboardInitial) {
                return const DashboardLoading();
              } else if (state is DoctorDashboardError) {
                return DashboardError(errMessage: state.errMessage);
              } else if (state is DoctorDashboardSuccess) {
                return RefreshIndicator(
                  onRefresh: () async {
                    await context
                        .read<DoctorDashboardCubit>()
                        .refreshDashboard();
                  },
                  color: ModernClinicalColors.primary,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DashboardHeader(dashboard: state.dashboard),
                        SizedBox(height: 20.h),
                        StatisticsCards(dashboard: state.dashboard),
                        SizedBox(height: 24.h),
                        const QuickActions(),
                        SizedBox(height: 24.h),
                        TodayAppointments(
                          appointments: state.todayAppointments,
                        ),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
