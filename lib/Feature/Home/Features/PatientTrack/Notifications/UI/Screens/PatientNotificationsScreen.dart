import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/cubit/patient_notifications_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/cubit/patient_notifications_state.dart';

class PatientNotificationsScreen extends StatefulWidget {
  const PatientNotificationsScreen({super.key});

  @override
  State<PatientNotificationsScreen> createState() => _PatientNotificationsScreenState();
}

class _PatientNotificationsScreenState extends State<PatientNotificationsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PatientNotificationsCubit>().loadNotifications();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20.sp, color: colorScheme.onSurface),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text('Notifications', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface)),
        actions: [
          TextButton(
            onPressed: () => context.read<PatientNotificationsCubit>().markAllAsRead(),
            child: Text('Mark all read', style: TextStyle(fontSize: 13.sp, color: colorScheme.primary, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
      body: BlocBuilder<PatientNotificationsCubit, PatientNotificationsState>(
        builder: (context, state) {
          if (state is PatientNotificationsLoading) {
            return Center(child: CircularProgressIndicator(color: colorScheme.primary));
          }

          if (state is PatientNotificationsLoaded) {
            if (state.notifications.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.notifications_none_rounded, size: 64.sp, color: colorScheme.outlineVariant),
                    SizedBox(height: 16.h),
                    Text('No Notifications Yet', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface)),
                    SizedBox(height: 8.h),
                    Text('You will receive updates about your bookings here', style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurfaceVariant)),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async => context.read<PatientNotificationsCubit>().loadNotifications(),
              child: ListView.separated(
                padding: EdgeInsets.all(20.w),
                itemCount: state.notifications.length,
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemBuilder: (context, index) {
                  final notif = state.notifications[index];
                  return Dismissible(
                    key: Key(notif.id),
                    direction: DismissDirection.endToStart,
                    onDismissed: (_) => context.read<PatientNotificationsCubit>().deleteNotification(notif.id),
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.only(right: 20.w),
                      decoration: BoxDecoration(
                        color: colorScheme.error,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Icon(Icons.delete_outline_rounded, color: Colors.white, size: 24.sp),
                    ),
                    child: Container(
                      padding: EdgeInsets.all(14.w),
                      decoration: BoxDecoration(
                        color: notif.isRead ? colorScheme.surfaceContainerHighest : colorScheme.primaryContainer.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: notif.isRead ? Colors.transparent : colorScheme.primary.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(10.w),
                            decoration: BoxDecoration(
                              color: colorScheme.primary.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.notifications_active_rounded, color: colorScheme.primary, size: 20.sp),
                          ),
                          SizedBox(width: 14.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(notif.title, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface)),
                                SizedBox(height: 4.h),
                                Text(notif.body, style: TextStyle(fontSize: 13.sp, color: colorScheme.onSurfaceVariant, height: 1.4)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
