import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Core/Services/Prefs.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class SubmittedPage extends StatelessWidget {
  const SubmittedPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle, color: Colors.green, size: 96.r),
          SizedBox(height: 12.h),
          Text(
            s.profileSubmittedSuccessfully,
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 40.h),

          GestureDetector(
            onTap: () {
              sl<Prefs>().setBool("completed_profile", true);
              sl<Prefs>().setBool("Doctor_status_under_review", true);

              context.go(Routes.underReview);
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 36.h),
              width: double.infinity,
              height: 48.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                gradient: LinearGradient(
                  colors: [
                    Color(0xEF02AC5D),
                    Color(0xE80192A9),
                    Color.fromARGB(90, 2, 76, 172),
                  ],
                ),
              ),
              child: Text(
                s.goToHome,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
