import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/utils/CustomWidgets/SnakeBar.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/cubit/complete_doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class DocumentsPage extends StatelessWidget {
  final VoidCallback onSubmit;
  const DocumentsPage({required this.onSubmit, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    FocusScope.of(context).unfocus();
    return BlocBuilder<CompleteDoctorProfileCubit, CompleteDoctorProfileState>(
      builder: (context, state) {
        final cubit = CompleteDoctorProfileCubit.get(context);
        final s = S.of(context);
        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.verificationDocuments,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12.h),
              _docRow(
                context,
                title: s.medicalLicense,
                fileName: cubit.medicalLicense?.name,
                onTap: cubit.pickMedicalLicense,
                uploadLabel: s.uploadFile,
              ),
              SizedBox(height: 8.h),
              _docRow(
                context,
                title: s.nationalId,
                fileName: cubit.nationalId?.name,
                onTap: cubit.pickNationalId,
                uploadLabel: s.uploadFile,
              ),
              SizedBox(height: 8.h),
              _docRow(
                context,
                title: s.graduationCertificate,
                fileName: cubit.graduationCertificate?.name,
                onTap: cubit.pickGraduationCertificate,
                uploadLabel: s.uploadFile,
              ),
              Spacer(),
              Row(
                children: [
                  Checkbox(
                    value: cubit.documentsConfirmed,
                    onChanged: (value) =>
                        cubit.setDocumentsConfirmed(value ?? false),
                  ),
                  Expanded(
                    child: Text(s.confirmInfoCorrect),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              BlocConsumer<
                CompleteDoctorProfileCubit,
                CompleteDoctorProfileState
              >(
                listener:
                    (BuildContext context, CompleteDoctorProfileState state) {
                      if (state is finalCompleteProfileError) {
                        showSnackBar(
                          context,
                          state.message,
                          color: Colors.red[400],
                        );
                      }
                      if (state is finalCompleteProfileSuccess) {
                        showSnackBar(
                          context,
                          s.profileCompletedSuccessfully,
                          color: Colors.green[400],
                        );
                        cubit.next();
                      }
                    },
                builder:
                    (BuildContext context, CompleteDoctorProfileState state) {
                      if (state is finalCompleteProfileLoading) {
                        return Center(child: CircularProgressIndicator());
                      }
                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: onSubmit,
                          child: Text(s.submit),
                        ),
                      );
                    },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _docRow(
    BuildContext context, {
    required String title,
    String? fileName,
    required VoidCallback onTap,
    required String uploadLabel,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title),
              if (fileName != null) ...[
                SizedBox(height: 4.h),
                Text(
                  fileName,
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
                ),
              ],
            ],
          ),
        ),
        ElevatedButton(onPressed: onTap, child: Text(uploadLabel)),
      ],
    );
  }
}
