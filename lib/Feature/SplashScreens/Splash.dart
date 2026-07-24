import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Core/Services/Prefs.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      handleNavigation();
    });
  }

  void handleNavigation() {
    final token = sl<Prefs>().getString("auth_token");
    final role = sl<Prefs>().getString("role");
    final isShowOnboarding = sl<Prefs>().getBool("showOnboarding");
    final isCompletedProfile = sl<Prefs>().getBool("completed_profile");
    final isUnderReview = sl<Prefs>().getBool("Doctor_status_under_review");

    if (!mounted) return;

    if (isShowOnboarding != true) {
      context.go(Routes.onboarding);
    } else if (token == null) {
      context.go(Routes.login);
    } else if (role == 'doctor' &&
        isCompletedProfile == true &&
        isUnderReview == false) {
      context.go(Routes.doctorDashboard);
    } else if (role == 'doctor' &&
        isCompletedProfile == true &&
        isUnderReview == true) {
      context.go(Routes.underReview);
    } else if (role == 'doctor' && isCompletedProfile == false) {
      context.go(Routes.completeProfile);
    } else {
      context.go(Routes.patientHomeScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          // color: ,
          gradient: LinearGradient(
            colors: [
              Color(0xffADA996),
              Color(0xffF2F2F2),
              Color(0xffDBDBDB),
              Color(0xffEAEAEA),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Image.asset(
            'assets/images/logo copy.png',
            fit: BoxFit.cover,
            width: 350.w,
            height: 800.h,
          ),
        ),
      ),
    );
  }
}
