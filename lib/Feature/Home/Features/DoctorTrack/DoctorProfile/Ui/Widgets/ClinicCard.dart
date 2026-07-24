import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorClinicModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/cubit/doctor_profile_cubit.dart';

class ClinicCard extends StatelessWidget {
  final DoctorClinicModel? clinic;
  final DoctorProfileCubit cubit;

  const ClinicCard({super.key, required this.clinic, required this.cubit});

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
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
            child: Row(
              children: [
                Icon(Icons.local_hospital_outlined, size: 20.r, color: const Color(0xFF1A56DB)),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text('Clinic Information', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp)),
                ),
              ],
            ),
          ),
          if (clinic == null)
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Center(
                child: Text(
                  'No clinic information added yet.',
                  style: TextStyle(color: Colors.grey, fontSize: 13.sp),
                ),
              ),
            )
          else ...[
            _ClinicRow(icon: Icons.business_outlined, label: 'Clinic Name', value: clinic!.clinicName ?? '—'),
            _ClinicRow(icon: Icons.location_on_outlined, label: 'Address', value: clinic!.address ?? '—'),
            _ClinicRow(icon: Icons.location_city_outlined, label: 'City', value: clinic!.city ?? '—'),
            _ClinicRow(icon: Icons.phone_outlined, label: 'Phone', value: clinic!.clinicPhone ?? '—', isLast: true),
          ],
          SizedBox(height: 4.h),
        ],
      ),
    );
  }
}

class _ClinicRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isLast;

  const _ClinicRow({required this.icon, required this.label, required this.value, this.isLast = false});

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
