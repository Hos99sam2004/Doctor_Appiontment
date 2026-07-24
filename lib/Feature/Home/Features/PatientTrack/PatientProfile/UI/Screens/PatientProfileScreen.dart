import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/Logic/cubit/patient_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/Logic/cubit/patient_profile_state.dart';

class PatientProfileScreen extends StatefulWidget {
  const PatientProfileScreen({super.key});

  @override
  State<PatientProfileScreen> createState() => _PatientProfileScreenState();
}

class _PatientProfileScreenState extends State<PatientProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PatientProfileCubit>().loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20.sp, color: colorScheme.onSurface),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text('My Profile', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface)),
      ),
      body: BlocBuilder<PatientProfileCubit, PatientProfileState>(
        builder: (context, state) {
          if (state is PatientProfileLoading) {
            return Center(child: CircularProgressIndicator(color: colorScheme.primary));
          }

          if (state is PatientProfileLoaded) {
            final p = state.profile;
            final fullName = p['full_name'] ?? p['fullName'] ?? 'Patient';
            final email = p['email'] ?? '';
            final avatarUrl = p['avatar_url'];

            return SingleChildScrollView(
              padding: EdgeInsets.all(20.w),
              child: Column(
                children: [
                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 50.r,
                          backgroundColor: colorScheme.primaryContainer,
                          backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl) : null,
                          child: avatarUrl == null ? Icon(Icons.person, size: 50.sp, color: colorScheme.primary) : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () => context.push(Routes.editProfile),
                            child: Container(
                              padding: EdgeInsets.all(8.w),
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.edit_rounded, size: 16.sp, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(fullName, style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface)),
                  SizedBox(height: 4.h),
                  Text(email, style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurfaceVariant)),
                  SizedBox(height: 28.h),
                  _buildOptionTile(
                    context: context,
                    colorScheme: colorScheme,
                    icon: Icons.person_outline_rounded,
                    title: 'Edit Profile',
                    onTap: () => context.push(Routes.editProfile),
                  ),
                  _buildOptionTile(
                    context: context,
                    colorScheme: colorScheme,
                    icon: Icons.calendar_today_outlined,
                    title: 'My Bookings',
                    onTap: () => context.push(Routes.myBookings),
                  ),
                  _buildOptionTile(
                    context: context,
                    colorScheme: colorScheme,
                    icon: Icons.favorite_border_rounded,
                    title: 'Favorite Doctors',
                    onTap: () => context.push(Routes.favorites),
                  ),
                  _buildOptionTile(
                    context: context,
                    colorScheme: colorScheme,
                    icon: Icons.notifications_none_rounded,
                    title: 'Notifications',
                    onTap: () => context.push(Routes.patientNotifications),
                  ),
                  _buildOptionTile(
                    context: context,
                    colorScheme: colorScheme,
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    onTap: () => context.push(Routes.patientSettings),
                  ),
                  SizedBox(height: 20.h),
                  _buildOptionTile(
                    context: context,
                    colorScheme: colorScheme,
                    icon: Icons.logout_rounded,
                    title: 'Log Out',
                    isDanger: true,
                    onTap: () {
                      context.read<PatientProfileCubit>().logout();
                      context.go(Routes.login);
                    },
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildOptionTile({
    required BuildContext context,
    required ColorScheme colorScheme,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDanger = false,
  }) {
    final color = isDanger ? colorScheme.error : colorScheme.onSurface;
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        tileColor: colorScheme.surfaceContainerHighest,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
        leading: Icon(icon, color: color, size: 22.sp),
        title: Text(title, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600, color: color)),
        trailing: Icon(Icons.chevron_right_rounded, color: isDanger ? colorScheme.error : colorScheme.onSurfaceVariant),
      ),
    );
  }
}
