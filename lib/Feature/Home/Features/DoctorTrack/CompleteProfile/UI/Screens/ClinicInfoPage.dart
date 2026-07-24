import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/utils/CustomWidgets/inputField.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Controllers/CompleteProfileController.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/cubit/complete_doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class ClinicInfoPage extends StatelessWidget {
  final CompleteprofileController controllers;
  final GlobalKey<FormState> formKey;
  const ClinicInfoPage({
    Key? key,
    required this.controllers,
    required this.formKey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = CompleteDoctorProfileCubit.get(context);
    final s = S.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Form(
        key: formKey,
        autovalidateMode: cubit.autovalidateMode,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.clinicInformation,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.h),
            InputField(
              label: s.clinicName,
              icon: Icons.apartment,
              mycontroller: controllers.clinicName,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.clinicNameRequired;
                }
                return null;
              },
            ),
            SizedBox(height: 12.h),
            InputField(
              label: s.clinicPhone,
              icon: Icons.phone,
              isPhone: true,
              mycontroller: controllers.clinicPhone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.clinicPhoneRequired;
                }
                if (!RegExp(r'^[0-9+]{7,15}$').hasMatch(value)) {
                  return s.phoneInvalid;
                }
                return null;
              },
            ),
            SizedBox(height: 12.h),
            InputField(
              label: s.address,
              icon: Icons.location_on,
              mycontroller: controllers.clinicAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.addressRequired;
                }
                return null;
              },
            ),
            SizedBox(height: 12.h),
            InputField(
              label: s.city,
              icon: Icons.location_city,
              mycontroller: controllers.clinicCity,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.cityRequired;
                }
                return null;
              },
            ),
            SizedBox(height: 12.h),
            Container(
              height: 140.h,
              color: Colors.grey.shade200,
              child: Center(child: Text('Map placeholder')),
            ),
          ],
        ),
      ),
    );
  }
}
