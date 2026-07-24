import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/models/TodayAppointmentModel.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class TodayAppointments extends StatelessWidget {
  final List<TodayAppointmentModel> appointments;

  const TodayAppointments({super.key, required this.appointments});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              s.todayAppointments,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF0F172A),
              ),
            ),
            InkWell(
              onTap: () => context.push(Routes.doctorAppointments),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                child: Row(
                  children: [
                    Text(
                      s.appointmentsCount(appointments.length),
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1A56DB),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 12.r,
                      color: const Color(0xFF1A56DB),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        if (appointments.isEmpty)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24.r),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.event_available_rounded,
                  size: 40.r,
                  color: Colors.grey.shade400,
                ),
                SizedBox(height: 8.h),
                Text(
                  s.noAppointmentsToday,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: appointments.length,
            separatorBuilder: (context, index) => SizedBox(height: 10.h),
            itemBuilder: (context, index) {
              final item = appointments[index];
              return _buildAppointmentCard(context, item);
            },
          ),
      ],
    );
  }

  Widget _buildAppointmentCard(
    BuildContext context,
    TodayAppointmentModel item,
  ) {
    final statusColor = _getStatusColor(item.status);
    final statusBgColor = _getStatusBgColor(item.status);
    final s = S.of(context);

    return InkWell(
      onTap: () => context.push(Routes.doctorAppointments),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colors.grey.shade200, width: 1.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8.r,
              offset: Offset(0, 3.h),
            ),
          ],
        ),
        child: Row(
          children: [
            // Patient Avatar
            CircleAvatar(
              radius: 24.r,
              backgroundColor: const Color(0xFFEFF6FF),
              backgroundImage:
                  item.patientAvatar != null && item.patientAvatar!.isNotEmpty
                  ? NetworkImage(item.patientAvatar!)
                  : null,
              child: item.patientAvatar == null || item.patientAvatar!.isEmpty
                  ? Icon(
                      Icons.person_outline_rounded,
                      color: const Color(0xFF1A56DB),
                      size: 24.r,
                    )
                  : null,
            ),
            SizedBox(width: 12.w),
            // Patient Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.patientName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        size: 14.r,
                        color: const Color(0xFF64748B),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        item.appointmentTime,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF64748B),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Status Chip
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: statusBgColor,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                _translateStatus(s, item.status),
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: statusColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return const Color(0xFF10B981);
      case 'cancelled':
        return const Color(0xFFEF4444);
      case 'confirmed':
      case 'upcoming':
      default:
        return const Color(0xFF1A56DB);
    }
  }

  Color _getStatusBgColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return const Color(0xFFECFDF5);
      case 'cancelled':
        return const Color(0xFFFEF2F2);
      case 'confirmed':
      case 'upcoming':
      default:
        return const Color(0xFFEFF6FF);
    }
  }

  String _translateStatus(S s, String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return s.statusCompleted;
      case 'cancelled':
        return s.statusCancelled;
      case 'confirmed':
      case 'upcoming':
        return s.statusConfirmed;
      default:
        return status;
    }
  }
}
