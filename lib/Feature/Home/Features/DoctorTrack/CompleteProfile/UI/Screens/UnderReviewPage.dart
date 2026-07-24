import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Core/networks/ServiceHelper.dart'
    show UrlLauncherService;
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/cubit/complete_doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/UI/Screens/RejectedPage.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class UnderReviewPage extends StatelessWidget {
  const UnderReviewPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = CompleteDoctorProfileCubit.get(context);
    final String? docId = cubit.supabase.auth.currentUser?.id;
    final s = S.of(context);

    print('Current Doctor Auth ID: $docId');

    if (docId == null) {
      return Scaffold(
        body: Center(
          child: Text('User not authenticated. Please log in again.'),
        ),
      );
    }
    return Scaffold(
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: cubit.supabase
            .from('doctors')
            .stream(primaryKey: ['user_id'])
            .eq('user_id', docId),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            print('Supabase Stream Error: ${snapshot.error}');
            return Center(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Text(
                  'Error loading status: ${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.sp, color: Colors.red),
                ),
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'Doctor profile not found in database.',
                style: TextStyle(fontSize: 14.sp, color: Colors.orange),
              ),
            );
          }

          final doctorData = snapshot.data!.first;
          final String status = doctorData['status'] ?? 'pending';

          if (status.toLowerCase() == 'approved') {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.go(Routes.doctorDashboard);
            });
            return const Center(child: CircularProgressIndicator());
          }

          if (status.toLowerCase() == 'rejected') {
            return RejectedWidget();
          }

          return Center(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.hourglass_top_rounded,
                    size: 96.r,
                    color: Colors.indigo,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    s.profileUnderReview,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    s.underReviewDescription,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 32.h),
                  ElevatedButton(
                    child: Text(s.contactSupport),
                    onPressed: () => UrlLauncherService.openWhatsApp(
                      context,
                      phone: "01017783841",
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
}
