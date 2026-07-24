import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyPatientsWidget extends StatelessWidget {
  const EmptyPatientsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.r),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.people_outline_rounded, size: 56.r, color: const Color(0xFF1A56DB)),
            ),
            SizedBox(height: 20.h),
            Text('No Patients Found',
                style: TextStyle(
                    fontSize: 18.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
            SizedBox(height: 8.h),
            Text('Your patient list is empty.\nPatients will appear here after appointments.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B), height: 1.5)),
          ],
        ),
      ),
    );
  }
}
