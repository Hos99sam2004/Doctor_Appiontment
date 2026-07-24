import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/cubit/notifications_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/cubit/notifications_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Ui/Widgets/NotificationCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Ui/Widgets/NotificationsLoading.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<NotificationsCubit>()..listenToNotifications(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: Text(
            'Notifications',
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
          actions: [
            Builder(
              builder: (ctx) => TextButton(
                onPressed: () {
                  ctx.read<NotificationsCubit>().markAllAsRead();
                },
                child: Text(
                  'Mark all as read',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1A56DB),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              final cubit = context.read<NotificationsCubit>();

              if (state is NotificationsLoading || state is NotificationsInitial) {
                return const NotificationsLoadingWidget();
              }

              if (state is NotificationsError) {
                return NotificationsErrorWidget(
                  message: state.message,
                  onRetry: cubit.listenToNotifications,
                );
              }

              if (state is NotificationsLoaded) {
                final list = state.notifications;
                if (list.isEmpty) {
                  return const EmptyNotificationsWidget();
                }

                return ListView.separated(
                  padding: EdgeInsets.all(16.r),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    final item = list[index];
                    return NotificationCard(
                      notification: item,
                      onTap: () {
                        if (!item.isRead) {
                          cubit.markAsRead(item.notificationId);
                        }
                      },
                      onDelete: () {
                        cubit.deleteNotification(item.notificationId);
                      },
                    );
                  },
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
