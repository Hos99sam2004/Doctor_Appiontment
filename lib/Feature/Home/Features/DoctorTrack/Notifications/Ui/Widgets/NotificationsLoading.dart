import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationsLoadingWidget extends StatelessWidget {
  const NotificationsLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(color: const Color(0xFF1A56DB)),
    );
  }
}

class NotificationsErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const NotificationsErrorWidget({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline_rounded, size: 56.r, color: const Color(0xFFEF4444)),
            SizedBox(height: 16.h),
            Text('Error Loading Notifications',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
            SizedBox(height: 8.h),
            Text(message, textAlign: TextAlign.center, style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B))),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: Icon(Icons.refresh_rounded, size: 20.r, color: Colors.white),
              label: Text('Retry', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A56DB),
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyNotificationsWidget extends StatelessWidget {
  const EmptyNotificationsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.r),
              decoration: BoxDecoration(color: const Color(0xFFEFF6FF), shape: BoxShape.circle),
              child: Icon(Icons.notifications_off_outlined, size: 56.r, color: const Color(0xFF1A56DB)),
            ),
            SizedBox(height: 20.h),
            Text('No Notifications', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
            SizedBox(height: 8.h),
            Text('You\'re all caught up! New updates, appointments, and reviews will appear here.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B), height: 1.5)),
          ],
        ),
      ),
    );
  }
}
