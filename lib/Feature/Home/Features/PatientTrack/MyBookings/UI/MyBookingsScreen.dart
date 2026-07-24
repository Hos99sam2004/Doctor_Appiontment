import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_bookings_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_bookings_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientBookingModel.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, String>> _tabs = [
    {'label': 'Upcoming', 'status': 'pending'},
    {'label': 'Completed', 'status': 'completed'},
    {'label': 'Cancelled', 'status': 'cancelled'},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        context.read<PatientBookingsCubit>().loadBookings(status: _tabs[_tabController.index]['status']!);
      }
    });
    context.read<PatientBookingsCubit>().loadBookings(status: 'pending');
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
        title: Text(
          'My Bookings',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700),
          unselectedLabelStyle: TextStyle(fontSize: 14.sp),
          labelColor: colorScheme.primary,
          unselectedLabelColor: colorScheme.onSurfaceVariant,
          indicatorColor: colorScheme.primary,
          indicatorSize: TabBarIndicatorSize.tab,
          tabs: _tabs.map((t) => Tab(text: t['label'])).toList(),
        ),
      ),
      body: BlocBuilder<PatientBookingsCubit, PatientBookingsState>(
        builder: (context, state) {
          if (state is PatientBookingsLoading) {
            return Center(child: CircularProgressIndicator(color: colorScheme.primary));
          }
          if (state is PatientBookingsLoaded) {
            if (state.bookings.isEmpty) {
              return _buildEmptyState(colorScheme, state.activeTab);
            }
            return RefreshIndicator(
              onRefresh: () => context.read<PatientBookingsCubit>().loadBookings(
                    status: _tabs[_tabController.index]['status']!,
                  ),
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                itemCount: state.bookings.length,
                separatorBuilder: (_, __) => SizedBox(height: 14.h),
                itemBuilder: (context, index) => _BookingCard(
                  booking: state.bookings[index],
                  activeTab: state.activeTab,
                  onCancel: () async {
                    final confirmed = await _showCancelDialog(context, colorScheme);
                    if (confirmed == true) {
                      context.read<PatientBookingsCubit>().cancelBooking(state.bookings[index].id);
                    }
                  },
                ),
              ),
            );
          }
          if (state is PatientBookingsError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48.sp, color: colorScheme.error),
                  SizedBox(height: 12.h),
                  Text(state.message, style: TextStyle(color: colorScheme.error)),
                  SizedBox(height: 12.h),
                  FilledButton(
                    onPressed: () => context.read<PatientBookingsCubit>().loadBookings(
                          status: _tabs[_tabController.index]['status']!,
                        ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildEmptyState(ColorScheme colorScheme, String tab) {
    String message = 'No ${tab} appointments';
    IconData icon = Icons.calendar_today_outlined;
    if (tab == 'pending') {
      message = 'No upcoming appointments';
      icon = Icons.calendar_today_outlined;
    } else if (tab == 'completed') {
      message = 'No completed appointments yet';
      icon = Icons.check_circle_outline_rounded;
    } else {
      message = 'No cancelled appointments';
      icon = Icons.cancel_outlined;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64.sp, color: colorScheme.outlineVariant),
          SizedBox(height: 16.h),
          Text(
            message,
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurfaceVariant),
          ),
          SizedBox(height: 8.h),
          Text(
            'Book an appointment to get started',
            style: TextStyle(fontSize: 14.sp, color: colorScheme.outlineVariant),
          ),
          SizedBox(height: 20.h),
          FilledButton.icon(
            onPressed: () => context.push(Routes.allDoctors),
            icon: const Icon(Icons.search_rounded),
            label: const Text('Find a Doctor'),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showCancelDialog(BuildContext context, ColorScheme colorScheme) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        title: Text('Cancel Appointment', style: TextStyle(fontWeight: FontWeight.w800)),
        content: const Text('Are you sure you want to cancel this appointment? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Keep'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: colorScheme.error),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}

// ─── Booking Card ────────────────────────────────────────────────────────────

class _BookingCard extends StatelessWidget {
  final PatientBookingModel booking;
  final String activeTab;
  final VoidCallback onCancel;

  const _BookingCard({
    required this.booking,
    required this.activeTab,
    required this.onCancel,
  });

  Color _statusColor(String status, ColorScheme colorScheme) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return colorScheme.error;
      default:
        return colorScheme.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final statusColor = _statusColor(booking.status, colorScheme);

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14.r),
                child: booking.doctorAvatar != null
                    ? Image.network(
                        booking.doctorAvatar!,
                        width: 60.w,
                        height: 60.h,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _placeholder(colorScheme),
                      )
                    : _placeholder(colorScheme),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. ${booking.doctorName}',
                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(booking.doctorSpecialty, style: TextStyle(fontSize: 13.sp, color: colorScheme.primary)),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  booking.status[0].toUpperCase() + booking.status.substring(1),
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w700, color: statusColor),
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Divider(color: colorScheme.outlineVariant, height: 1),
          SizedBox(height: 14.h),
          Row(
            children: [
              _infoChip(colorScheme, Icons.calendar_today_outlined, booking.appointmentDate),
              SizedBox(width: 12.w),
              _infoChip(colorScheme, Icons.access_time_rounded, booking.appointmentTime),
              SizedBox(width: 12.w),
              _infoChip(colorScheme, Icons.payments_outlined, 'EGP ${booking.price.toStringAsFixed(0)}'),
            ],
          ),
          if (activeTab == 'pending') ...[
            SizedBox(height: 14.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => context.push(Routes.rescheduleAppointment, extra: {
                      'appointmentId': booking.id,
                      'doctorId': booking.doctorId,
                      'doctorName': booking.doctorName,
                    }),
                    icon: Icon(Icons.edit_calendar_rounded, size: 16.sp),
                    label: const Text('Reschedule'),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onCancel,
                    icon: Icon(Icons.cancel_outlined, size: 16.sp),
                    label: const Text('Cancel'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colorScheme.error,
                      side: BorderSide(color: colorScheme.error.withOpacity(0.5)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                    ),
                  ),
                ),
              ],
            ),
          ] else if (activeTab == 'completed') ...[
            SizedBox(height: 14.h),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => context.push(Routes.addReview, extra: {
                  'doctorId': booking.doctorId,
                  'doctorName': booking.doctorName,
                }),
                icon: Icon(Icons.rate_review_outlined, size: 16.sp),
                label: const Text('Write a Review'),
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _placeholder(ColorScheme colorScheme) {
    return Container(
      width: 60.w,
      height: 60.h,
      color: colorScheme.primaryContainer,
      child: Icon(Icons.person, color: colorScheme.primary, size: 28.sp),
    );
  }

  Widget _infoChip(ColorScheme colorScheme, IconData icon, String text) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          children: [
            Icon(icon, size: 13.sp, color: colorScheme.onSurfaceVariant),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                text,
                style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurface),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
