import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Controllers/CompleteProfileController.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/cubit/complete_doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Core/utils/CustomWidgets/inputField.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class ProfessionalInfoPage extends StatelessWidget {
  final CompleteprofileController controllers;
  final GlobalKey<FormState> formKey;
  const ProfessionalInfoPage({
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
              s.professionalInformation,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.h),

            DropdownButtonFormField<String>(
              value: cubit.selectedSpecialtyId,
              items: cubit.specialties
                  .map(
                    (e) => DropdownMenuItem(value: e.id, child: Text(e.name)),
                  )
                  .toList(),
              onChanged: (value) {
                cubit.selectedSpecialtyId = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.selectSpecialty;
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: s.specialty,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                prefixIcon: const Icon(Icons.medical_services),
              ),
            ),
            SizedBox(height: 20.h),
            InputField(
              label: s.yearsOfExperience,
              icon: Icons.timer,
              mycontroller: controllers.experienceYears,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.yearsRequired;
                }
                final number = int.tryParse(value);
                if (number == null || number < 0) {
                  return s.enterValidYears;
                }
                return null;
              },
            ),
            SizedBox(height: 20.h),
            InputField(
              label: s.licenseNumber,
              icon: Icons.badge_outlined,
              mycontroller: controllers.licenseNumber,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.licenseRequired;
                }
                return null;
              },
            ),
            SizedBox(height: 20.h),
            InputField(
              label: s.consultationPrice,
              icon: Icons.currency_exchange,
              mycontroller: controllers.consultationPrice,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.priceRequired;
                }
                final number = double.tryParse(value);
                if (number == null || number <= 0) {
                  return s.enterValidPrice;
                }
                return null;
              },
            ),
            SizedBox(height: 20.h),
            InputField(
              label: s.aboutYou,
              icon: Icons.info_outline,
              mycontroller: controllers.about,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.aboutRequired;
                }
                if (value.length < 10) {
                  return s.aboutMinLength;
                }
                return null;
              },
              hint: s.shareShortBio,
            ),
          ],
        ),
      ),
    );
  }
}
