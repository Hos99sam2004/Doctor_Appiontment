import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/cubit/medical_records_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/cubit/medical_records_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Ui/Widgets/AddMedicalRecordBottomSheet.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Ui/Widgets/EmptyMedicalRecord.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Ui/Widgets/MedicalRecordCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Ui/Widgets/MedicalRecordError.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Ui/Widgets/MedicalRecordLoading.dart';

class MedicalRecords extends StatelessWidget {
  const MedicalRecords({super.key});

  void _openAddSheet(BuildContext context) {
    final cubit = context.read<MedicalRecordsCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddMedicalRecordBottomSheet(cubit: cubit),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MedicalRecordsCubit>()..getMedicalRecords(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: Text(
            'Medical Records',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0F172A),
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
        ),
        floatingActionButton: Builder(
          builder: (ctx) => FloatingActionButton.extended(
            onPressed: () => _openAddSheet(ctx),
            backgroundColor: const Color(0xFF8B5CF6),
            icon: Icon(Icons.add_rounded, color: Colors.white, size: 22.r),
            label: Text(
              'Add Record',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<MedicalRecordsCubit, MedicalRecordsState>(
            builder: (context, state) {
              final cubit = context.read<MedicalRecordsCubit>();

              if (state is MedicalRecordsLoading || state is MedicalRecordsInitial) {
                return const MedicalRecordLoading();
              }

              if (state is MedicalRecordsError) {
                return MedicalRecordError(
                  message: state.message,
                  onRetry: cubit.refreshMedicalRecords,
                );
              }

              if (state is MedicalRecordsLoaded) {
                final records = state.records;
                if (records.isEmpty) {
                  return EmptyMedicalRecord(onAdd: () => _openAddSheet(context));
                }

                return RefreshIndicator(
                  onRefresh: cubit.refreshMedicalRecords,
                  color: const Color(0xFF8B5CF6),
                  child: ListView.separated(
                    padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 80.h),
                    itemCount: records.length,
                    separatorBuilder: (_, __) => SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      final item = records[index];
                      return MedicalRecordCard(
                        record: item,
                        onTap: () {
                          // Detail view option
                        },
                        onDelete: () {
                          cubit.deleteMedicalRecord(item.recordId);
                        },
                      );
                    },
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
