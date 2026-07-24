import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_doctors_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_doctors_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';

class DoctorDetailScreen extends StatefulWidget {
  final String doctorId;

  const DoctorDetailScreen({super.key, required this.doctorId});

  @override
  State<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<DoctorDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PatientDoctorsCubit>().getDoctorDetails(widget.doctorId);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocBuilder<PatientDoctorsCubit, PatientDoctorsState>(
      builder: (context, state) {
        if (state is PatientDoctorsLoading) {
          return Scaffold(
            body: Center(child: CircularProgressIndicator(color: colorScheme.primary)),
          );
        }
        if (state is PatientDoctorDetailLoaded) {
          return _DoctorDetailBody(doctor: state.doctor);
        }
        if (state is PatientDoctorsError) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48.sp, color: colorScheme.error),
                  SizedBox(height: 12.h),
                  Text(state.message, style: TextStyle(color: colorScheme.error)),
                  SizedBox(height: 16.h),
                  FilledButton(
                    onPressed: () => context.read<PatientDoctorsCubit>().getDoctorDetails(widget.doctorId),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }
        return Scaffold(body: Center(child: CircularProgressIndicator(color: colorScheme.primary)));
      },
    );
  }
}

// ─── Body ────────────────────────────────────────────────────────────────────

class _DoctorDetailBody extends StatelessWidget {
  final PatientDoctorModel doctor;

  const _DoctorDetailBody({required this.doctor});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          _buildSliverHeader(context, colorScheme),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildDoctorNameCard(colorScheme),
                SizedBox(height: 20.h),
                _buildStatsRow(colorScheme),
                SizedBox(height: 20.h),
                _buildAboutSection(colorScheme),
                SizedBox(height: 20.h),
                _buildWorkingHoursSection(colorScheme),
                SizedBox(height: 100.h),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context, colorScheme),
    );
  }

  Widget _buildSliverHeader(BuildContext context, ColorScheme colorScheme) {
    return SliverAppBar(
      expandedHeight: 300.h,
      pinned: true,
      backgroundColor: colorScheme.surface,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).maybePop(),
        child: Container(
          margin: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: colorScheme.surface.withOpacity(0.9),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.arrow_back_ios_new_rounded, size: 18.sp, color: colorScheme.onSurface),
        ),
      ),
      actions: [
        Container(
          margin: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: colorScheme.surface.withOpacity(0.9),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(Icons.favorite_border_rounded, size: 20.sp, color: colorScheme.onSurface),
            onPressed: () {},
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            doctor.avatarUrl != null
                ? Image.network(
                    doctor.avatarUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: colorScheme.primaryContainer,
                      child: Icon(Icons.person, size: 80.sp, color: colorScheme.primary),
                    ),
                  )
                : Container(
                    color: colorScheme.primaryContainer,
                    child: Icon(Icons.person, size: 80.sp, color: colorScheme.primary),
                  ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 60.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, colorScheme.surface],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorNameCard(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dr. ${doctor.fullName}',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w800,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    doctor.specialtyName,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colorScheme.primary, colorScheme.secondary],
                ),
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Column(
                children: [
                  Text(
                    doctor.rating.toStringAsFixed(1),
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800, color: Colors.white),
                  ),
                  Icon(Icons.star_rounded, size: 16.sp, color: Colors.white70),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        if (doctor.clinicAddress != null)
          Row(
            children: [
              Icon(Icons.location_on_rounded, size: 16.sp, color: colorScheme.primary),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(
                  doctor.clinicAddress!,
                  style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurfaceVariant),
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildStatsRow(ColorScheme colorScheme) {
    return Row(
      children: [
        _statItem(
          colorScheme,
          icon: Icons.people_outline_rounded,
          label: 'Patients',
          value: '${(doctor.totalReviews * 8)}+',
        ),
        _divider(colorScheme),
        _statItem(
          colorScheme,
          icon: Icons.work_outline_rounded,
          label: 'Experience',
          value: '${doctor.experienceYears}yrs',
        ),
        _divider(colorScheme),
        _statItem(
          colorScheme,
          icon: Icons.star_outline_rounded,
          label: 'Reviews',
          value: '${doctor.totalReviews}',
        ),
      ],
    );
  }

  Widget _statItem(ColorScheme colorScheme, {required IconData icon, required String label, required String value}) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer.withOpacity(0.4),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20.sp, color: colorScheme.primary),
            SizedBox(height: 6.h),
            Text(
              value,
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 12.sp, color: colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider(ColorScheme colorScheme) => SizedBox(width: 10.w);

  Widget _buildAboutSection(ColorScheme colorScheme) {
    final about = doctor.about?.isNotEmpty == true
        ? doctor.about!
        : 'Dr. ${doctor.fullName} is an experienced ${doctor.specialtyName} specialist dedicated to providing excellent patient care and treatment.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About Doctor',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface),
        ),
        SizedBox(height: 10.h),
        Text(
          about,
          style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurfaceVariant, height: 1.6),
        ),
      ],
    );
  }

  Widget _buildWorkingHoursSection(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Working Hours',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Icon(Icons.access_time_rounded, size: 20.sp, color: colorScheme.primary),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mon - Fri: 9:00 AM - 5:00 PM',
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurface),
                  ),
                  Text(
                    'Sat: 9:00 AM - 1:00 PM',
                    style: TextStyle(fontSize: 13.sp, color: colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  'Available',
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600, color: Colors.green.shade700),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context, ColorScheme colorScheme) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 28.h),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [BoxShadow(color: colorScheme.shadow.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, -4))],
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Consultation Fee', style: TextStyle(fontSize: 12.sp, color: colorScheme.onSurfaceVariant)),
              Text(
                'EGP ${doctor.consultationPrice.toStringAsFixed(0)}',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.primary),
              ),
            ],
          ),
          SizedBox(width: 20.w),
          Expanded(
            child: FilledButton.icon(
              onPressed: () {
                context.push(Routes.selectTimeSlot, extra: {
                  'doctorId': doctor.id,
                  'doctorName': doctor.fullName,
                  'doctorSpecialty': doctor.specialtyName,
                  'consultationPrice': doctor.consultationPrice,
                });
              },
              icon: Icon(Icons.calendar_month_rounded, size: 18.sp),
              label: Text('Book Appointment', style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700)),
              style: FilledButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
