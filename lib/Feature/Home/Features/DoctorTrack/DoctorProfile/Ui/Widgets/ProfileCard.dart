import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorProfileModel.dart';

class ProfileCard extends StatelessWidget {
  final DoctorProfileModel profile;

  const ProfileCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(title: 'Personal Information', icon: Icons.person_outline_rounded),
          _ProfileRow(icon: Icons.email_outlined, label: 'Email', value: profile.email ?? '—'),
          _ProfileRow(icon: Icons.phone_outlined, label: 'Phone', value: profile.phone ?? '—'),
          _ProfileRow(icon: Icons.badge_outlined, label: 'License', value: profile.licenseNumber ?? '—'),
          _ProfileRow(icon: Icons.work_history_outlined, label: 'Experience', value: profile.experienceYears != null ? '${profile.experienceYears} years' : '—'),
          _ProfileRow(icon: Icons.attach_money_rounded, label: 'Consultation', value: profile.consultationPrice != null ? '\$${profile.consultationPrice!.toStringAsFixed(0)}' : '—', isLast: true),
          if (profile.about != null && profile.about!.isNotEmpty) ...[
            Divider(height: 1, color: Colors.grey.shade200),
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.sp, color: const Color(0xFF1A56DB))),
                  SizedBox(height: 6.h),
                  Text(profile.about!, style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700, height: 1.5)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;

  const _SectionHeader({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
      child: Row(
        children: [
          Icon(icon, size: 20.r, color: const Color(0xFF1A56DB)),
          SizedBox(width: 8.w),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp)),
        ],
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isLast;

  const _ProfileRow({required this.icon, required this.label, required this.value, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            children: [
              Icon(icon, size: 18.r, color: Colors.grey),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: TextStyle(fontSize: 11.sp, color: Colors.grey)),
                    SizedBox(height: 2.h),
                    Text(value, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast) Divider(height: 1, color: Colors.grey.shade100, indent: 46.w),
      ],
    );
  }
}
