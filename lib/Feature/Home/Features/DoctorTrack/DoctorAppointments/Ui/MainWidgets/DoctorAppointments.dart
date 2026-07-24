import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/cubit/doctor_appointments_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/cubit/doctor_appointments_state.dart';
// import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/models/AppointmentDetailsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Ui/Widgets/AppointmentCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Ui/Widgets/AppointmentDetailsSheet.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Ui/Widgets/AppointmentError.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Ui/Widgets/AppointmentFilter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Ui/Widgets/AppointmentLoading.dart';

class DoctorAppointments extends StatelessWidget {
  const DoctorAppointments({super.key});

  void _showDetailsSheet(
    BuildContext context,
    DoctorAppointmentsCubit cubit,
    String appointmentId,
  ) async {
    final details = await cubit.repo.getAppointmentDetails(appointmentId);
    if (!context.mounted) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => AppointmentDetailsSheet(
        details: details,
        onStatusChange: (newStatus) {
          cubit.changeStatus(appointmentId, newStatus);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<DoctorAppointmentsCubit>()..getAppointments(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: Text(
            'Doctor Appointments Management',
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
        body: SafeArea(
          child: BlocBuilder<DoctorAppointmentsCubit, DoctorAppointmentsState>(
            builder: (context, state) {
              if (state is DoctorAppointmentsLoading ||
                  state is DoctorAppointmentsInitial) {
                return const AppointmentLoading();
              } else if (state is DoctorAppointmentsError) {
                return AppointmentError(
                  message: state.message,
                  onRetry: () =>
                      context.read<DoctorAppointmentsCubit>().getAppointments(),
                );
              } else if (state is DoctorAppointmentsSuccess) {
                final cubit = context.read<DoctorAppointmentsCubit>();
                final items = state.filteredAppointments;

                return RefreshIndicator(
                  onRefresh: () async {
                    await cubit.refreshAppointments();
                  },
                  color: const Color(0xFF1A56DB),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    child: Column(
                      children: [
                        AppointmentFilter(
                          selectedTab: state.selectedStatusFilter,
                          onTabChanged: (tab) => cubit.filterByStatus(tab),
                          onSearchChanged: (query) => cubit.searchByName(query),
                        ),
                        SizedBox(height: 16.h),
                        Expanded(
                          child: items.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.event_busy_rounded,
                                        size: 48.r,
                                        color: const Color(0xFF94A3B8),
                                      ),
                                      SizedBox(height: 12.h),
                                      Text(
                                        'No appointments found',
                                        style: TextStyle(
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w600,
                                          color: const Color(0xFF64748B),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.separated(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  itemCount: items.length,
                                  separatorBuilder: (_, __) =>
                                      SizedBox(height: 12.h),
                                  itemBuilder: (context, index) {
                                    final item = items[index];
                                    return AppointmentCard(
                                      appointment: item,
                                      onViewDetails: () => _showDetailsSheet(
                                        context,
                                        cubit,
                                        item.appointmentId,
                                      ),
                                    );
                                  },
                                ),
                        ),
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
