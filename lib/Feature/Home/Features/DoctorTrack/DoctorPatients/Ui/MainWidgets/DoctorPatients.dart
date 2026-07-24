import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/cubit/doctor_patients_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/cubit/doctor_patients_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Ui/Widgets/EmptyPatientsWidget.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Ui/Widgets/PatientCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Ui/Widgets/PatientDetailsBottomSheet.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Ui/Widgets/PatientStatistics.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Ui/Widgets/PatientsError.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Ui/Widgets/PatientsLoading.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Ui/Widgets/SearchPatientWidget.dart';

class DoctorPatients extends StatelessWidget {
  const DoctorPatients({super.key});

  void _showDetailsSheet(BuildContext context, String patientId) {
    context.read<DoctorPatientsCubit>().loadPatientDetails(patientId);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<DoctorPatientsCubit>(),
        child: PatientDetailsBottomSheet(patientId: patientId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DoctorPatientsCubit>()..getPatients(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: Text('My Patients',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
        ),
        body: SafeArea(
          child: BlocBuilder<DoctorPatientsCubit, DoctorPatientsState>(
            builder: (context, state) {
              final cubit = context.read<DoctorPatientsCubit>();

              if (state is DoctorPatientsLoading || state is DoctorPatientsInitial) {
                return const PatientsLoading();
              }

              if (state is DoctorPatientsError) {
                return PatientsError(message: state.message, onRetry: cubit.refreshPatients);
              }

              final patients = state is DoctorPatientsLoaded
                  ? state.patients
                  : state is DoctorPatientsSearching
                      ? state.results
                      : [];

              return RefreshIndicator(
                onRefresh: cubit.refreshPatients,
                color: const Color(0xFF1A56DB),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(16.r),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Stats only in loaded state
                            if (state is DoctorPatientsLoaded) ...[
                              PatientStatistics(
                                total: state.totalPatients,
                                active: state.activePatients,
                                newThisMonth: state.newThisMonth,
                              ),
                              SizedBox(height: 16.h),
                            ],
                            SearchPatientWidget(onChanged: (q) => cubit.searchPatients(q)),
                            SizedBox(height: 8.h),
                            Text(
                              '${patients.length} Patients',
                              style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B), fontWeight: FontWeight.w500),
                            ),
                            SizedBox(height: 12.h),
                          ],
                        ),
                      ),
                    ),
                    if (patients.isEmpty)
                      const SliverFillRemaining(child: EmptyPatientsWidget())
                    else
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 32.h),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => Padding(
                              padding: EdgeInsets.only(bottom: 12.h),
                              child: PatientCard(
                                patient: patients[index],
                                onViewDetails: () => _showDetailsSheet(context, patients[index].patientId),
                              ),
                            ),
                            childCount: patients.length,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
