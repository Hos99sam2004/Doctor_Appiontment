import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_bookings_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_bookings_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_doctors_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_doctors_state.dart';

class SelectTimeSlotScreen extends StatefulWidget {
  final String doctorId;
  final String doctorName;
  final String doctorSpecialty;
  final double consultationPrice;

  const SelectTimeSlotScreen({
    super.key,
    required this.doctorId,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.consultationPrice,
  });

  @override
  State<SelectTimeSlotScreen> createState() => _SelectTimeSlotScreenState();
}

class _SelectTimeSlotScreenState extends State<SelectTimeSlotScreen> {
  DateTime _selectedDate = DateTime.now();
  String? _selectedTime;
  final List<DateTime> _availableDates = [];

  @override
  void initState() {
    super.initState();
    _generateDates();
    _loadSlots();
  }

  void _generateDates() {
    final now = DateTime.now();
    for (int i = 0; i < 14; i++) {
      _availableDates.add(now.add(Duration(days: i)));
    }
  }

  void _loadSlots() {
    final dateStr = '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';
    context.read<PatientDoctorsCubit>().getDoctorDetails(widget.doctorId, date: dateStr);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocListener<PatientBookingsCubit, PatientBookingsState>(
      listener: (context, state) {
        if (state is BookingSuccess) {
          context.pushReplacement(Routes.bookingSuccess, extra: {
            'doctorName': widget.doctorName,
            'doctorSpecialty': widget.doctorSpecialty,
            'date': _selectedDate.toString(),
            'time': _selectedTime ?? '',
            'price': widget.consultationPrice,
          });
        }
        if (state is PatientBookingsError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: colorScheme.error),
          );
        }
      },
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        appBar: AppBar(
          backgroundColor: colorScheme.surface,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20.sp, color: colorScheme.onSurface),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: Text(
            'Select Time',
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              _buildDoctorSummary(colorScheme),
              SizedBox(height: 28.h),
              _buildSectionLabel('Select Date', colorScheme),
              SizedBox(height: 14.h),
              _buildDatePicker(colorScheme),
              SizedBox(height: 28.h),
              _buildSectionLabel('Available Time Slots', colorScheme),
              SizedBox(height: 14.h),
              _buildTimeSlots(colorScheme),
              SizedBox(height: 100.h),
            ],
          ),
        ),
        bottomNavigationBar: _buildBookButton(context, colorScheme),
      ),
    );
  }

  Widget _buildDoctorSummary(ColorScheme colorScheme) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withOpacity(0.3),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: colorScheme.primary.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 56.w,
            height: 56.h,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.person, size: 30.sp, color: colorScheme.onPrimary),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dr. ${widget.doctorName}',
                  style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface),
                ),
                Text(widget.doctorSpecialty, style: TextStyle(fontSize: 14.sp, color: colorScheme.primary)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Fee', style: TextStyle(fontSize: 12.sp, color: colorScheme.onSurfaceVariant)),
              Text(
                'EGP ${widget.consultationPrice.toStringAsFixed(0)}',
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700, color: colorScheme.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String label, ColorScheme colorScheme) {
    return Text(
      label,
      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface),
    );
  }

  Widget _buildDatePicker(ColorScheme colorScheme) {
    return SizedBox(
      height: 84.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _availableDates.length,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          final date = _availableDates[index];
          final isSelected = _selectedDate.day == date.day &&
              _selectedDate.month == date.month &&
              _selectedDate.year == date.year;
          final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
          final dayName = dayNames[date.weekday - 1];

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDate = date;
                _selectedTime = null;
              });
              _loadSlots();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 56.w,
              decoration: BoxDecoration(
                color: isSelected ? colorScheme.primary : colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: isSelected
                    ? [BoxShadow(color: colorScheme.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))]
                    : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    dayName,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? colorScheme.onPrimary.withOpacity(0.8) : colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    date.day.toString(),
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w800,
                      color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTimeSlots(ColorScheme colorScheme) {
    return BlocBuilder<PatientDoctorsCubit, PatientDoctorsState>(
      builder: (context, state) {
        List<String> slots = [];

        if (state is PatientDoctorDetailLoaded) {
          slots = state.availableSlots;
        } else {
          slots = ['08:00 AM', '09:00 AM', '10:00 AM', '11:00 AM', '01:00 PM', '02:00 PM', '04:00 PM', '05:00 PM'];
        }

        if (state is PatientDoctorsLoading) {
          return Center(child: CircularProgressIndicator(color: colorScheme.primary));
        }

        return Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: slots.map((time) {
            final isSelected = _selectedTime == time;
            return GestureDetector(
              onTap: () => setState(() => _selectedTime = time),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: isSelected ? colorScheme.primary : colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: isSelected ? colorScheme.primary : colorScheme.outlineVariant,
                  ),
                  boxShadow: isSelected
                      ? [BoxShadow(color: colorScheme.primary.withOpacity(0.25), blurRadius: 8, offset: const Offset(0, 3))]
                      : [],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: 15.sp,
                      color: isSelected ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildBookButton(BuildContext context, ColorScheme colorScheme) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 28.h),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [BoxShadow(color: colorScheme.shadow.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, -4))],
      ),
      child: BlocBuilder<PatientBookingsCubit, PatientBookingsState>(
        builder: (context, state) {
          final isLoading = state is BookingInProgress;
          return FilledButton(
            onPressed: _selectedTime == null || isLoading
                ? null
                : () {
                    final dateStr = '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';
                    context.read<PatientBookingsCubit>().bookAppointment(
                          doctorId: widget.doctorId,
                          date: dateStr,
                          time: _selectedTime!,
                        );
                  },
            style: FilledButton.styleFrom(
              minimumSize: Size(double.infinity, 54.h),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
            ),
            child: isLoading
                ? SizedBox(
                    width: 22.w,
                    height: 22.h,
                    child: CircularProgressIndicator(color: colorScheme.onPrimary, strokeWidth: 2.5),
                  )
                : Text(
                    _selectedTime == null ? 'Select a time slot' : 'Confirm Appointment',
                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
                  ),
          );
        },
      ),
    );
  }
}
