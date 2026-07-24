import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/utils/CustomWidgets/SnakeBar.dart';
import 'package:hossam_templete_for_apps/Core/utils/CustomWidgets/inputField.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Controllers/CompleteProfileController.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/cubit/complete_doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class PersonalInfoPage extends StatelessWidget {
  final CompleteprofileController controllers;
  final GlobalKey<FormState> formKey;
  PersonalInfoPage({Key? key, required this.controllers, required this.formKey})
    : super(key: key);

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
              s.personalInformation,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.h),
            Center(
              child:
                  BlocConsumer<
                    CompleteDoctorProfileCubit,
                    CompleteDoctorProfileState
                  >(
                    listener: (context, state) {
                      if (state is CompleteProfileUploadAvatarError) {
                        showSnackBar(
                          context,
                          s.avatarUploadedSuccess,
                          color: Colors.red[400],
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state is CompleteProfileUploadAvatarLoading) {
                        return Center(child: const CircularProgressIndicator());
                      }
                      return InkWell(
                        onTap: () {
                          CompleteDoctorProfileCubit.get(
                            context,
                          ).uploadDoctorAvatar();
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14.r),
                          child:
                              CompleteDoctorProfileCubit.get(
                                    context,
                                  ).doctorProfile?['avatar_url'] ==
                                  null
                              ? Icon(
                                  Icons.person,
                                  size: 56.sp,
                                  color: const Color.fromARGB(255, 23, 17, 17),
                                )
                              : Image.network(
                                  CompleteDoctorProfileCubit.get(
                                        context,
                                      ).doctorProfile?['avatar_url'] ??
                                      "https://images.unsplash.com/photo-1552058544-f2b08422138a?w=200",
                                  width: 120.w,
                                  height: 120.h,
                                  fit: BoxFit.cover,
                                ),
                        ),
                      );
                    },
                  ),
            ),
            SizedBox(height: 20.h),
            InputField(
              label: s.doctorName,
              icon: Icons.person,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.fullNameRequired;
                }
                if (value.length < 2) {
                  return s.mustBeAtLeast3Char;
                }
                return null;
              },
              mycontroller: controllers.fullName
                ..text =
                    CompleteDoctorProfileCubit.get(
                      context,
                    ).doctorProfile?['full_name'] ??
                    '',
            ),
            SizedBox(height: 20.h),
            InputField(
              label: s.doctorPhone,
              icon: Icons.phone,
              mycontroller: controllers.doctorPhone
                ..text =
                    CompleteDoctorProfileCubit.get(
                      context,
                    ).doctorProfile?['phone'] ??
                    '',
              isPhone: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return s.phoneRequired;
                }
                if (value.length != 11) {
                  return s.phoneLengthInvalid;
                }
                if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(value)) {
                  return s.phoneInvalid;
                }
                return null;
              },
            ),
            SizedBox(height: 20.h),
            InputField(
              label: s.doctorEmail,
              icon: Icons.email,
              mycontroller: TextEditingController(
                text:
                    CompleteDoctorProfileCubit.get(
                      context,
                    ).doctorProfile?['email'] ??
                    '',
              ),
              isEmail: true,
              readOnly: true,
            ),
          ],
        ),
      ),
    );
  }
}
