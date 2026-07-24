
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class IntroPage extends StatelessWidget {
  final VoidCallback onStart;
  const IntroPage({required this.onStart, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20.h),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.assignment, size: 120.r, color: Colors.indigo),
                SizedBox(height: 20.h),
                Text(
                  s.completeYourProfile,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  s.completeProfileSubtitle,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        
        ],
      ),
    );
  }
}

