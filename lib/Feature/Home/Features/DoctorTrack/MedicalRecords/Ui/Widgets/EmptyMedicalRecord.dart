import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyMedicalRecord extends StatelessWidget {
  final VoidCallback onAdd;
  const EmptyMedicalRecord({super.key, required this.onAdd});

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
              decoration: BoxDecoration(color: const Color(0xFFF5F3FF), shape: BoxShape.circle),
              child: Icon(Icons.assignment_outlined, size: 56.r, color: const Color(0xFF8B5CF6)),
            ),
            SizedBox(height: 20.h),
            Text('No Medical Records', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
            SizedBox(height: 8.h),
            Text('No medical records yet.\nAdd a diagnosis or vital signs for your patients.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B), height: 1.5)),
            SizedBox(height: 20.h),
            ElevatedButton.icon(
              onPressed: onAdd,
              icon: Icon(Icons.add_rounded, color: Colors.white, size: 20.r),
              label: Text('Add Record', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B5CF6),
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
