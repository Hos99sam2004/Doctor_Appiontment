import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/cubit/complete_doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class Completedoctorprofile extends StatefulWidget {
  const Completedoctorprofile({super.key});

  @override
  State<Completedoctorprofile> createState() => _CompletedoctorprofileState();
}

class _CompletedoctorprofileState extends State<Completedoctorprofile> {
  @override
  void initState() {
    super.initState();
    CompleteDoctorProfileCubit.get(context).getDoctorProfile(context);
    CompleteDoctorProfileCubit.get(context).getSpecialization();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = CompleteDoctorProfileCubit.get(context);
    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.completeYourProfile),
        centerTitle: true,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 8.h),
            BlocBuilder<CompleteDoctorProfileCubit, CompleteDoctorProfileState>(
              builder: (context, state) {
                return _StepHeader(index: cubit.index, onTap: cubit.goTo);
              },
            ),
            Expanded(
              child: PageView(
                controller: cubit.controller,
                physics: const NeverScrollableScrollPhysics(),
                children: cubit.pages,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 22.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocBuilder<
                    CompleteDoctorProfileCubit,
                    CompleteDoctorProfileState
                  >(
                    builder: (context, state) {
                      if (cubit.index > 0 &&
                          cubit.index < cubit.pages.length - 2)
                        return TextButton(
                          onPressed: cubit.back,
                          child: Text(s.back),
                        );
                      else
                        return const SizedBox(width: 64);
                    },
                  ),
                  BlocBuilder<
                    CompleteDoctorProfileCubit,
                    CompleteDoctorProfileState
                  >(
                    builder: (context, state) {
                      return (cubit.index >= 4)
                          ? SizedBox()
                          : ElevatedButton(
                              onPressed: () {
                                if (cubit.index == 0) {
                                  cubit.next();
                                  return;
                                }

                                if (cubit.index >= 1 && cubit.index <= 3) {
                                  if (!cubit.validateCurrentPage()) return;
                                  cubit.next();
                                  return;
                                }

                                if (cubit.index == cubit.pages.length - 1) {
                                  Navigator.of(context).maybePop();
                                }
                              },
                              child: Text(
                                cubit.index == 0
                                    ? s.letsGetStarted
                                    : (cubit.index == cubit.pages.length - 1
                                          ? s.done
                                          : s.next),
                              ),
                            );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 22.h),
          ],
        ),
      ),
    );
  }
}

class _StepHeader extends StatelessWidget {
  final int index;
  final void Function(int) onTap;
  const _StepHeader({required this.index, required this.onTap, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final steps = [
      s.stepStart,
      s.stepPersonal,
      s.stepProfessional,
      s.stepClinic,
      s.stepDocuments,
    ];
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(5, (i) {
          final active = (i == index || (index == 5 && i == 4));
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i + (i == 4 && index >= 5 ? 5 : 0)),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 14.r,
                    backgroundColor: active
                        ? colorScheme.primary
                        : colorScheme.surfaceContainerHighest,
                    child: Text(
                      '${i + 1}',
                      style: TextStyle(color: colorScheme.onPrimary),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    steps[i],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
