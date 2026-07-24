import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_doctors_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_doctors_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientSpecialtyModel.dart';

class AllDoctorsScreen extends StatefulWidget {
  final String? initialSpecialtyId;
  final String? initialSpecialtyName;

  const AllDoctorsScreen({
    super.key,
    this.initialSpecialtyId,
    this.initialSpecialtyName,
  });

  @override
  State<AllDoctorsScreen> createState() => _AllDoctorsScreenState();
}

class _AllDoctorsScreenState extends State<AllDoctorsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedSpecialtyId = 'all';

  // We show a hardcoded specialty filter bar from what gets loaded
  final List<PatientSpecialtyModel> _quickFilters = [];

  @override
  void initState() {
    super.initState();
    if (widget.initialSpecialtyId != null) {
      _selectedSpecialtyId = widget.initialSpecialtyId!;
    }
    context.read<PatientDoctorsCubit>().getAllDoctors(
          specialtyId: _selectedSpecialtyId,
        );
  }

  @override
  void dispose() {
    _searchController.dispose();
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
          widget.initialSpecialtyName ?? 'All Doctors',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: _buildSearchBar(colorScheme),
          ),
          Expanded(
            child: BlocBuilder<PatientDoctorsCubit, PatientDoctorsState>(
              builder: (context, state) {
                if (state is PatientDoctorsLoading) {
                  return Center(child: CircularProgressIndicator(color: colorScheme.primary));
                }
                if (state is PatientDoctorsLoaded) {
                  if (state.doctors.isEmpty) {
                    return _buildEmptyState(colorScheme);
                  }
                  return RefreshIndicator(
                    onRefresh: () async {
                      await context.read<PatientDoctorsCubit>().getAllDoctors(
                            specialtyId: _selectedSpecialtyId,
                            searchQuery: _searchController.text,
                          );
                    },
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                      itemCount: state.doctors.length,
                      separatorBuilder: (_, __) => SizedBox(height: 16.h),
                      itemBuilder: (context, index) => _DoctorListCard(
                        doctor: state.doctors[index],
                        onTap: () => context.push(
                          Routes.doctorDetail,
                          extra: {'doctorId': state.doctors[index].id},
                        ),
                      ),
                    ),
                  );
                }
                if (state is PatientDoctorsError) {
                  return _buildErrorState(state.message, colorScheme);
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(ColorScheme colorScheme) {
    return Container(
      height: 52.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: colorScheme.onSurfaceVariant, size: 20.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (q) {
                context.read<PatientDoctorsCubit>().getAllDoctors(
                      specialtyId: _selectedSpecialtyId,
                      searchQuery: q,
                    );
              },
              style: TextStyle(fontSize: 15.sp, color: colorScheme.onSurface),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search doctors, specialties...',
                hintStyle: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 15.sp),
              ),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();
                context.read<PatientDoctorsCubit>().getAllDoctors(
                      specialtyId: _selectedSpecialtyId,
                      searchQuery: '',
                    );
                setState(() {});
              },
              child: Icon(Icons.close_rounded, color: colorScheme.onSurfaceVariant, size: 18.sp),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 64.sp, color: colorScheme.outlineVariant),
          SizedBox(height: 16.h),
          Text(
            'No doctors found',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurfaceVariant),
          ),
          SizedBox(height: 8.h),
          Text(
            'Try a different search or specialty',
            style: TextStyle(fontSize: 14.sp, color: colorScheme.outlineVariant),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message, ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline_rounded, size: 64.sp, color: colorScheme.error),
          SizedBox(height: 16.h),
          Text('Something went wrong', style: TextStyle(fontSize: 16.sp, color: colorScheme.onSurface)),
          SizedBox(height: 12.h),
          FilledButton(
            onPressed: () => context.read<PatientDoctorsCubit>().getAllDoctors(specialtyId: _selectedSpecialtyId),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

// ─── Doctor List Card ────────────────────────────────────────────────────────

class _DoctorListCard extends StatelessWidget {
  final PatientDoctorModel doctor;
  final VoidCallback? onTap;

  const _DoctorListCard({required this.doctor, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildAvatar(colorScheme),
            SizedBox(width: 14.w),
            Expanded(child: _buildInfo(colorScheme)),
            SizedBox(width: 8.w),
            Icon(Icons.arrow_forward_ios_rounded, size: 16.sp, color: colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(ColorScheme colorScheme) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: doctor.avatarUrl != null
          ? Image.network(
              doctor.avatarUrl!,
              width: 88.w,
              height: 96.h,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _placeholder(colorScheme),
            )
          : _placeholder(colorScheme),
    );
  }

  Widget _placeholder(ColorScheme colorScheme) {
    return Container(
      width: 88.w,
      height: 96.h,
      color: colorScheme.primaryContainer,
      child: Icon(Icons.person, size: 38.sp, color: colorScheme.primary),
    );
  }

  Widget _buildInfo(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                'Dr. ${doctor.fullName}',
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 6.w),
            _ratingBadge(colorScheme),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          doctor.specialtyName,
          style: TextStyle(fontSize: 14.sp, color: colorScheme.primary, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Icon(Icons.location_on_outlined, size: 14.sp, color: colorScheme.onSurfaceVariant),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                doctor.clinicAddress ?? 'Medical Center',
                style: TextStyle(fontSize: 13.sp, color: colorScheme.onSurfaceVariant),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        Row(
          children: [
            Icon(Icons.work_outline_rounded, size: 14.sp, color: colorScheme.onSurfaceVariant),
            SizedBox(width: 3.w),
            Text(
              '${doctor.experienceYears}yrs exp • EGP ${doctor.consultationPrice.toStringAsFixed(0)}',
              style: TextStyle(fontSize: 12.sp, color: colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ],
    );
  }

  Widget _ratingBadge(ColorScheme colorScheme) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: 13.sp, color: Colors.amber),
          SizedBox(width: 3.w),
          Text(
            doctor.rating.toStringAsFixed(1),
            style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w700, color: Colors.amber.shade800),
          ),
        ],
      ),
    );
  }
}
