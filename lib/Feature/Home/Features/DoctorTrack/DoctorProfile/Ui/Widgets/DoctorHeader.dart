import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/cubit/doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorProfileModel.dart';

class DoctorHeader extends StatelessWidget {
  final DoctorProfileModel profile;
  final DoctorProfileCubit cubit;

  const DoctorHeader({super.key, required this.profile, required this.cubit});

  Future<void> _pickAndUploadAvatar(BuildContext context) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked == null) return;
    await cubit.uploadAvatar(File(picked.path));
  }

  @override
  Widget build(BuildContext context) {
    final isApproved = profile.status.toLowerCase() == 'approved';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 20.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A56DB), Color(0xFF0EA5E9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 46.r,
                backgroundColor: Colors.white.withOpacity(0.2),
                backgroundImage: profile.avatarUrl != null && profile.avatarUrl!.isNotEmpty
                    ? NetworkImage(profile.avatarUrl!)
                    : null,
                child: profile.avatarUrl == null || profile.avatarUrl!.isEmpty
                    ? Icon(Icons.person_rounded, size: 50.r, color: Colors.white)
                    : null,
              ),
              GestureDetector(
                onTap: () => _pickAndUploadAvatar(context),
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.camera_alt_rounded, size: 16.r, color: const Color(0xFF1A56DB)),
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                profile.fullName,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              if (isApproved) ...[
                SizedBox(width: 6.w),
                Icon(Icons.verified_rounded, color: Colors.white, size: 20.r),
              ],
            ],
          ),
          SizedBox(height: 4.h),
          if (profile.specialtyName != null)
            Text(
              profile.specialtyName!,
              style: TextStyle(fontSize: 14.sp, color: Colors.white70),
            ),
          SizedBox(height: 10.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: _getStatusColor(profile.status).withOpacity(0.2),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: _getStatusColor(profile.status), width: 1.w),
            ),
            child: Text(
              profile.status.toUpperCase(),
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.bold,
                color: _getStatusColor(profile.status),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return const Color(0xFF4ADE80);
      case 'pending':
        return const Color(0xFFFBBF24);
      case 'rejected':
        return const Color(0xFFF87171);
      default:
        return Colors.white70;
    }
  }
}
