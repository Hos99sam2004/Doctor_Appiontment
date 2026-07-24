import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';

class BookingSuccessScreen extends StatelessWidget {
  final String doctorName;
  final String doctorSpecialty;
  final String date;
  final String time;
  final double price;

  const BookingSuccessScreen({
    super.key,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.date,
    required this.time,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              _buildSuccessIcon(colorScheme),
              SizedBox(height: 28.h),
              Text(
                'Booking Confirmed! 🎉',
                style: TextStyle(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w800,
                  color: colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              Text(
                'Your appointment has been successfully booked. You will receive a confirmation shortly.',
                style: TextStyle(
                  fontSize: 15.sp,
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32.h),
              _buildSummaryCard(colorScheme),
              const Spacer(),
              _buildButtons(context, colorScheme),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon(ColorScheme colorScheme) {
    return Container(
      width: 110.w,
      height: 110.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primary, colorScheme.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Icon(Icons.check_rounded, size: 56.sp, color: Colors.white),
    );
  }

  Widget _buildSummaryCard(ColorScheme colorScheme) {
    final rows = [
      {'label': 'Doctor', 'value': 'Dr. $doctorName'},
      {'label': 'Specialty', 'value': doctorSpecialty},
      {'label': 'Date', 'value': date.split('T').first},
      {'label': 'Time', 'value': time},
      {'label': 'Fee', 'value': 'EGP ${price.toStringAsFixed(0)}'},
    ];

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: rows.asMap().entries.map((entry) {
          final i = entry.key;
          final row = entry.value;
          return Column(
            children: [
              if (i > 0) Divider(color: colorScheme.outlineVariant, height: 24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    row['label']!,
                    style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurfaceVariant),
                  ),
                  Text(
                    row['value']!,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildButtons(BuildContext context, ColorScheme colorScheme) {
    return Column(
      children: [
        FilledButton(
          onPressed: () => context.push(Routes.myBookings),
          style: FilledButton.styleFrom(
            minimumSize: Size(double.infinity, 54.h),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          ),
          child: Text('View My Bookings', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700)),
        ),
        SizedBox(height: 12.h),
        OutlinedButton(
          onPressed: () => context.go(Routes.patientHomeScreen),
          style: OutlinedButton.styleFrom(
            minimumSize: Size(double.infinity, 54.h),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          ),
          child: Text('Back to Home', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}
