import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/networks/ServiceHelper.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class RejectedWidget extends StatelessWidget {
  RejectedWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cancel_outlined, size: 96.r, color: Colors.redAccent),
            SizedBox(height: 16.h),
            Text(
              s.applicationRejected,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: Colors.redAccent,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              s.rejectedDescription,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () {
                UrlLauncherService.showActionSheet(
                  context,
                  email: 'wnasrhossam256@gmail.com',
                  phone: "01017783841",
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              child: Text(
                s.contactWithAdmin,
                style: TextStyle(fontSize: 14.sp, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
