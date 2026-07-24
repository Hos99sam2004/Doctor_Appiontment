import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/cubit/doctor_schedule_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/cubit/doctor_schedule_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/DoctorScheduleModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Ui/Widgets/AddTimeDialog.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Ui/Widgets/AvailableSlotsWidget.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Ui/Widgets/ScheduleCalendar.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Ui/Widgets/ScheduleError.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Ui/Widgets/ScheduleLoading.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Ui/Widgets/WorkingHoursCard.dart';

class DoctorSchedule extends StatelessWidget {
  const DoctorSchedule({super.key});

  void _showAddEditSheet(
    BuildContext context, {
    DoctorScheduleModel? existing,
    required String defaultDay,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => AddTimeDialog(
        existingSchedule: existing,
        defaultDay: defaultDay,
        onSave: (model) {
          final cubit = context.read<DoctorScheduleCubit>();
          if (existing != null) {
            cubit.updateSchedule(model);
          } else {
            cubit.addSchedule(model);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<DoctorScheduleCubit>()..getSchedules(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: Text(
            'Doctor Schedule Management',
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
        floatingActionButton: Builder(
          builder: (ctx) => FloatingActionButton.extended(
            onPressed: () {
              final cubit = ctx.read<DoctorScheduleCubit>();
              _showAddEditSheet(
                ctx,
                defaultDay: cubit.selectedDay,
              );
            },
            backgroundColor: const Color(0xFF1A56DB),
            icon: const Icon(Icons.add_rounded, color: Colors.white),
            label: Text(
              'Add Hours',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<DoctorScheduleCubit, DoctorScheduleState>(
            builder: (context, state) {
              if (state is DoctorScheduleLoading ||
                  state is DoctorScheduleInitial) {
                return const ScheduleLoading();
              } else if (state is DoctorScheduleError) {
                return ScheduleError(
                  message: state.message,
                  onRetry: () =>
                      context.read<DoctorScheduleCubit>().getSchedules(),
                );
              } else if (state is DoctorScheduleLoaded) {
                final cubit = context.read<DoctorScheduleCubit>();
                final String currentDay = state.selectedDay;

                final DoctorScheduleModel? daySchedule =
                    state.schedules.cast<DoctorScheduleModel?>().firstWhere(
                          (s) =>
                              s?.dayOfWeek.toLowerCase() ==
                              currentDay.toLowerCase(),
                          orElse: () => null,
                        );

                return RefreshIndicator(
                  onRefresh: () async {
                    await cubit.refreshSchedules();
                  },
                  color: const Color(0xFF1A56DB),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.all(16.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ScheduleCalendar(
                          selectedDay: currentDay,
                          onDaySelected: (day) => cubit.selectDay(day),
                        ),
                        SizedBox(height: 20.h),
                        WorkingHoursCard(
                          schedule: daySchedule,
                          onAdd: () => _showAddEditSheet(
                            context,
                            defaultDay: currentDay,
                          ),
                          onEdit: () => _showAddEditSheet(
                            context,
                            existing: daySchedule,
                            defaultDay: currentDay,
                          ),
                          onDelete: () {
                            if (daySchedule != null) {
                              cubit.deleteSchedule(daySchedule.id);
                            }
                          },
                        ),
                        SizedBox(height: 24.h),
                        AvailableSlotsWidget(
                          slots: state.availableSlots,
                          dayOfWeek: currentDay,
                        ),
                        SizedBox(height: 80.h), // Spacing for FAB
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
