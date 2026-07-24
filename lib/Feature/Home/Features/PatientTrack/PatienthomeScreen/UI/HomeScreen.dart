import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Core/Services/Prefs.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_home_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_home_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatienthomeScreen/UI/Widgets/PopularDoctorCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatienthomeScreen/UI/Widgets/SpecialtyCategoryCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Logic/cubit/home_cubit.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PatientHomescreen extends StatefulWidget {
  PatientHomescreen({super.key});

  @override
  State<PatientHomescreen> createState() => _PatientHomescreenState();
}

class _PatientHomescreenState extends State<PatientHomescreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    HomeCubit.get(context).getProfile(context);
    context.read<PatientHomeCubit>().loadHomeData();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final s = S.of(context);

    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {
        if (state is HomeFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errMessage), backgroundColor: colorScheme.error),
          );
        }
      },
      builder: (context, homeState) {
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: () async {
                await context.read<PatientHomeCubit>().refreshHomeData();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),
                    _buildHeader(s, homeState),
                    SizedBox(height: 20.h),
                    Text(
                      s.keepTakingCare,
                      style: TextStyle(
                        fontSize: 30.sp,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    _buildSearchBar(s),
                    SizedBox(height: 28.h),
                    BlocBuilder<PatientHomeCubit, PatientHomeState>(
                      builder: (context, state) {
                        if (state is PatientHomeLoading) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 40.h),
                              child: CircularProgressIndicator(color: colorScheme.primary),
                            ),
                          );
                        }
                        if (state is PatientHomeLoaded) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionTitle(s.serviceCategory, s, onSeeAll: null),
                              SizedBox(height: 16.h),
                              _buildSpecialtiesList(state),
                              SizedBox(height: 28.h),
                              _buildSectionTitle(s.popularDoctors, s, onSeeAll: () {
                                context.push(Routes.allDoctors);
                              }),
                              SizedBox(height: 16.h),
                              _buildPopularDoctorsList(state.popularDoctors),
                            ],
                          );
                        }
                        if (state is PatientHomeError) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 40.h),
                              child: Column(
                                children: [
                                  Icon(Icons.error_outline, size: 48.sp, color: colorScheme.error),
                                  SizedBox(height: 12.h),
                                  Text(state.message, style: TextStyle(color: colorScheme.error)),
                                  SizedBox(height: 12.h),
                                  FilledButton(
                                    onPressed: () => context.read<PatientHomeCubit>().loadHomeData(),
                                    child: const Text('Retry'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: _buildBottomNav(colorScheme),
        );
      },
    );
  }

  Widget _buildHeader(S s, HomeState homeState) {
    final colorScheme = Theme.of(context).colorScheme;
    final avatarUrl = HomeCubit.get(context).userProfile?['avatar_url'];
    final fullName = HomeCubit.get(context).userProfile?['full_name'] ?? 'User';

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello 👋',
                style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurfaceVariant),
              ),
              Text(
                fullName,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Row(
          children: [
            IconButton(
              onPressed: () => context.push(Routes.patientNotifications),
              icon: Icon(Icons.notifications_none_rounded, size: 24.sp, color: colorScheme.onSurface),
            ),
            IconButton(
              onPressed: () => context.push(Routes.favorites),
              icon: Icon(Icons.favorite_border_rounded, size: 22.sp, color: colorScheme.onSurface),
            ),
            IconButton(
              onPressed: () => context.push(Routes.myBookings),
              icon: Icon(Icons.calendar_today_rounded, size: 22.sp, color: colorScheme.onSurface),
            ),
            SizedBox(width: 4.w),
            GestureDetector(
              onTap: () => context.push(Routes.patientProfile),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14.r),
                child: avatarUrl != null
                    ? Image.network(
                        avatarUrl,
                        width: 44.w,
                        height: 44.h,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _avatarPlaceholder(colorScheme),
                      )
                    : _avatarPlaceholder(colorScheme),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _avatarPlaceholder(ColorScheme colorScheme) {
    return Container(
      width: 44.w,
      height: 44.h,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Icon(Icons.person, size: 26.sp, color: colorScheme.onSurfaceVariant),
    );
  }

  Widget _buildSearchBar(S s) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () => context.push(Routes.search),
      child: Container(
        height: 56.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: colorScheme.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.search_rounded, color: colorScheme.onSurfaceVariant, size: 22.sp),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                s.search,
                style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 16.sp),
              ),
            ),
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(Icons.tune_rounded, color: colorScheme.primary, size: 18.sp),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, S s, {VoidCallback? onSeeAll}) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: colorScheme.onSurface,
          ),
        ),
        if (onSeeAll != null)
          GestureDetector(
            onTap: onSeeAll,
            child: Text(
              s.seeAll,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.primary,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSpecialtiesList(PatientHomeLoaded state) {
    if (state.specialties.isEmpty) {
      // Fallback static categories
      final cats = [
        {'icon': '🧑‍⚕️', 'label': 'Doctor'},
        {'icon': '👩‍⚕️', 'label': 'Nurse'},
        {'icon': '💊', 'label': 'Drug'},
        {'icon': '🧑‍🍼', 'label': 'Care'},
      ];
      return SizedBox(
        height: 110.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: cats.length,
          separatorBuilder: (_, __) => SizedBox(width: 12.w),
          itemBuilder: (_, i) => _staticCategoryCard(cats[i]),
        ),
      );
    }

    return SizedBox(
      height: 110.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: state.specialties.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (context, index) => SpecialtyCategoryCard(
          specialty: state.specialties[index],
          onTap: () {
            context.push(Routes.allDoctors, extra: {
              'specialtyId': state.specialties[index].id,
              'specialtyName': state.specialties[index].name,
            });
          },
        ),
      ),
    );
  }

  Widget _staticCategoryCard(Map<String, String> cat) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: 90.w,
      height: 110.h,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(cat['icon']!, style: TextStyle(fontSize: 30.sp)),
          SizedBox(height: 8.h),
          Text(
            cat['label']!,
            style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurface),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularDoctorsList(List<PatientDoctorModel> doctors) {
    if (doctors.isEmpty) {
      return Center(
        child: Text(
          'No doctors available',
          style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      );
    }

    return SizedBox(
      height: 280.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: doctors.length,
        separatorBuilder: (_, __) => SizedBox(width: 14.w),
        itemBuilder: (context, index) => PopularDoctorCard(
          doctor: doctors[index],
          onTap: () {
            context.push(Routes.doctorDetail, extra: {'doctorId': doctors[index].id});
          },
        ),
      ),
    );
  }

  Widget _buildBottomNav(ColorScheme colorScheme) {
    final icons = [
      Icons.home_rounded,
      Icons.calendar_today_rounded,
      Icons.chat_bubble_outline_rounded,
      Icons.person_outline_rounded,
    ];

    return NavigationBar(
      selectedIndex: _currentIndex,
      onDestinationSelected: (index) {
        setState(() => _currentIndex = index);
        if (index == 1) context.push(Routes.myBookings);
      },
      backgroundColor: colorScheme.surface,
      elevation: 0,
      destinations: icons.map((icon) => NavigationDestination(
        icon: Icon(icon),
        label: '',
      )).toList(),
    );
  }
}
