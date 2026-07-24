import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/Logic/cubit/reschedule_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/Logic/cubit/reschedule_state.dart';

class RescheduleAppointmentScreen extends StatefulWidget {
  final String appointmentId;
  final String doctorId;
  final String doctorName;

  const RescheduleAppointmentScreen({
    super.key,
    required this.appointmentId,
    required this.doctorId,
    required this.doctorName,
  });

  @override
  State<RescheduleAppointmentScreen> createState() => _RescheduleAppointmentScreenState();
}

class _RescheduleAppointmentScreenState extends State<RescheduleAppointmentScreen> {
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  String? _selectedTime;

  @override
  void initState() {
    super.initState();
    _loadSlots();
  }

  void _loadSlots() {
    final dateStr = '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';
    context.read<RescheduleCubit>().loadSlots(widget.doctorId, dateStr);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20.sp, color: colorScheme.onSurface),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text('Reschedule Appointment', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface)),
      ),
      body: BlocConsumer<RescheduleCubit, RescheduleState>(
        listener: (context, state) {
          if (state is RescheduleSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Appointment rescheduled successfully!'), backgroundColor: Colors.green),
            );
            Navigator.of(context).pop();
          }
          if (state is RescheduleError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: colorScheme.error),
            );
          }
        },
        builder: (context, state) {
          final isSubmitting = state is RescheduleSubmitting;

          return SingleChildScrollView(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Reschedule with Dr. ${widget.doctorName}',
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface),
                ),
                SizedBox(height: 24.h),
                Text('Select New Date', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface)),
                SizedBox(height: 12.h),
                CalendarDatePicker(
                  initialDate: _selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                  onDateChanged: (date) {
                    setState(() {
                      _selectedDate = date;
                      _selectedTime = null;
                    });
                    _loadSlots();
                  },
                ),
                SizedBox(height: 24.h),
                Text('Select New Time Slot', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface)),
                SizedBox(height: 12.h),
                if (state is RescheduleSlotsLoading)
                  Center(child: CircularProgressIndicator(color: colorScheme.primary))
                else if (state is RescheduleSlotsLoaded)
                  Wrap(
                    spacing: 10.w,
                    runSpacing: 10.h,
                    children: state.slots.map((time) {
                      final isSelected = _selectedTime == time;
                      return ChoiceChip(
                        label: Text(time),
                        selected: isSelected,
                        selectedColor: colorScheme.primary,
                        labelStyle: TextStyle(
                          color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (selected) {
                          setState(() => _selectedTime = selected ? time : null);
                        },
                      );
                    }).toList(),
                  ),
                SizedBox(height: 40.h),
                FilledButton(
                  onPressed: _selectedTime == null || isSubmitting
                      ? null
                      : () {
                          final dateStr = '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';
                          context.read<RescheduleCubit>().reschedule(
                                appointmentId: widget.appointmentId,
                                newDate: dateStr,
                                newTime: _selectedTime!,
                              );
                        },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 54.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  ),
                  child: isSubmitting
                      ? SizedBox(width: 22.w, height: 22.h, child: CircularProgressIndicator(color: colorScheme.onPrimary, strokeWidth: 2))
                      : Text('Confirm Reschedule', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
