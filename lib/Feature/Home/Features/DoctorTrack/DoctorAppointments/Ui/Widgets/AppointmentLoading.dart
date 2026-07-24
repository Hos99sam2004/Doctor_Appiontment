import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppointmentLoading extends StatelessWidget {
  const AppointmentLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 48.r,
            height: 48.r,
            child: const CircularProgressIndicator(
              strokeWidth: 3,
              color: Color(0xFF1A56DB),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Loading Appointments...',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
