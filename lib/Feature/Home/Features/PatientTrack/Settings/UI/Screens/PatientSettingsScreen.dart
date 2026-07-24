import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/Logic/cubit/patient_settings_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/Logic/cubit/patient_settings_state.dart';

class PatientSettingsScreen extends StatefulWidget {
  const PatientSettingsScreen({super.key});

  @override
  State<PatientSettingsScreen> createState() => _PatientSettingsScreenState();
}

class _PatientSettingsScreenState extends State<PatientSettingsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PatientSettingsCubit>().loadSettings();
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
        title: Text('Settings', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface)),
      ),
      body: BlocBuilder<PatientSettingsCubit, PatientSettingsState>(
        builder: (context, state) {
          if (state is PatientSettingsLoading) {
            return Center(child: CircularProgressIndicator(color: colorScheme.primary));
          }

          if (state is PatientSettingsLoaded) {
            final s = state.settings;
            final notifications = s['notifications'] as bool? ?? true;
            final darkMode = s['darkMode'] as bool? ?? false;
            final language = s['language'] as String? ?? 'English';

            return ListView(
              padding: EdgeInsets.all(20.w),
              children: [
                _buildSectionHeader('Preferences', colorScheme),
                SizedBox(height: 12.h),
                SwitchListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
                  tileColor: colorScheme.surfaceContainerHighest,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  secondary: Icon(Icons.notifications_active_outlined, color: colorScheme.primary),
                  title: Text('Push Notifications', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
                  value: notifications,
                  onChanged: (val) => context.read<PatientSettingsCubit>().updateSetting('notifications', val),
                ),
                SizedBox(height: 12.h),
                SwitchListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
                  tileColor: colorScheme.surfaceContainerHighest,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  secondary: Icon(Icons.dark_mode_outlined, color: colorScheme.primary),
                  title: Text('Dark Mode', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
                  value: darkMode,
                  onChanged: (val) => context.read<PatientSettingsCubit>().updateSetting('darkMode', val),
                ),
                SizedBox(height: 28.h),
                _buildSectionHeader('Account & Security', colorScheme),
                SizedBox(height: 12.h),
                ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
                  tileColor: colorScheme.surfaceContainerHighest,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  leading: Icon(Icons.language_rounded, color: colorScheme.primary),
                  title: Text('Language', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
                  trailing: Text(language, style: TextStyle(fontSize: 14.sp, color: colorScheme.primary, fontWeight: FontWeight.w700)),
                  onTap: () {
                    final nextLang = language == 'English' ? 'Arabic' : 'English';
                    context.read<PatientSettingsCubit>().updateSetting('language', nextLang);
                  },
                ),
                SizedBox(height: 12.h),
                ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
                  tileColor: colorScheme.surfaceContainerHighest,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  leading: Icon(Icons.lock_outline_rounded, color: colorScheme.primary),
                  title: Text('Change Password', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
                  trailing: Icon(Icons.chevron_right_rounded, color: colorScheme.onSurfaceVariant),
                  onTap: () {},
                ),
                SizedBox(height: 12.h),
                ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
                  tileColor: colorScheme.surfaceContainerHighest,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  leading: Icon(Icons.privacy_tip_outlined, color: colorScheme.primary),
                  title: Text('Privacy Policy', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
                  trailing: Icon(Icons.chevron_right_rounded, color: colorScheme.onSurfaceVariant),
                  onTap: () {},
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title, ColorScheme colorScheme) {
    return Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface));
  }
}
