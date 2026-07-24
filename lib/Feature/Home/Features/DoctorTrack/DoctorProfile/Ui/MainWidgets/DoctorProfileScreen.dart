import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/cubit/doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/cubit/doctor_profile_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Ui/Widgets/ClinicCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Ui/Widgets/DoctorHeader.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Ui/Widgets/ProfileActions.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Ui/Widgets/ProfileCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Ui/Widgets/StatisticsCard.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DoctorProfileCubit>()..getDoctorProfile(),
      child: const _DoctorProfileView(),
    );
  }
}

class _DoctorProfileView extends StatelessWidget {
  const _DoctorProfileView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('My Profile', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: BlocBuilder<DoctorProfileCubit, DoctorProfileState>(
        builder: (context, state) {
          if (state is DoctorProfileLoading || state is DoctorProfileInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DoctorProfileError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline_rounded, size: 60.r, color: Colors.red),
                  SizedBox(height: 16.h),
                  Text(state.message, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
                  SizedBox(height: 16.h),
                  ElevatedButton.icon(
                    onPressed: () => context.read<DoctorProfileCubit>().refreshProfile(),
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is DoctorProfileLoaded) {
            return RefreshIndicator(
              onRefresh: () => context.read<DoctorProfileCubit>().refreshProfile(),
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                children: [
                  DoctorHeader(profile: state.profile, cubit: context.read<DoctorProfileCubit>()),
                  SizedBox(height: 16.h),
                  StatisticsCard(profile: state.profile),
                  SizedBox(height: 16.h),
                  ProfileCard(profile: state.profile),
                  SizedBox(height: 16.h),
                  ClinicCard(clinic: state.clinic, cubit: context.read<DoctorProfileCubit>()),
                  SizedBox(height: 16.h),
                  ProfileActions(profile: state.profile, clinic: state.clinic),
                  SizedBox(height: 24.h),
                ],
              ),
            );
          }

          // During update — show stale UI with a progress indicator
          if (state is DoctorProfileUpdating || state is AvatarUploading) {
            return const Center(child: CircularProgressIndicator());
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
