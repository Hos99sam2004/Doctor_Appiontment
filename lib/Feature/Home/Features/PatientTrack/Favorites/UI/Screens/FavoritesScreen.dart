import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/Logic/cubit/patient_favorites_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/Logic/cubit/patient_favorites_state.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PatientFavoritesCubit>().loadFavorites();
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
        title: Text('My Favorites', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface)),
      ),
      body: BlocBuilder<PatientFavoritesCubit, PatientFavoritesState>(
        builder: (context, state) {
          if (state is PatientFavoritesLoading) {
            return Center(child: CircularProgressIndicator(color: colorScheme.primary));
          }

          if (state is PatientFavoritesLoaded) {
            if (state.favorites.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border_rounded, size: 64.sp, color: colorScheme.outlineVariant),
                    SizedBox(height: 16.h),
                    Text('No Favorite Doctors Yet', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface)),
                    SizedBox(height: 8.h),
                    Text('Tap the heart icon on any doctor to save them here', style: TextStyle(fontSize: 14.sp, color: colorScheme.onSurfaceVariant)),
                  ],
                ),
              );
            }

            return ListView.separated(
              padding: EdgeInsets.all(20.w),
              itemCount: state.favorites.length,
              separatorBuilder: (_, __) => SizedBox(height: 14.h),
              itemBuilder: (context, index) {
                final doctor = state.favorites[index];
                return Container(
                  padding: EdgeInsets.all(14.w),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(18.r),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28.r,
                        backgroundColor: colorScheme.primaryContainer,
                        backgroundImage: doctor.avatarUrl != null ? NetworkImage(doctor.avatarUrl!) : null,
                        child: doctor.avatarUrl == null ? Icon(Icons.person, color: colorScheme.primary) : null,
                      ),
                      SizedBox(width: 14.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dr. ${doctor.fullName}', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface)),
                            Text(doctor.specialtyName, style: TextStyle(fontSize: 13.sp, color: colorScheme.primary)),
                            SizedBox(height: 4.h),
                            Text('⭐ ${doctor.rating.toStringAsFixed(1)} • EGP ${doctor.consultationPrice.toStringAsFixed(0)}', style: TextStyle(fontSize: 12.sp, color: colorScheme.onSurfaceVariant)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.favorite_rounded, color: Colors.red, size: 24.sp),
                        onPressed: () => context.read<PatientFavoritesCubit>().toggleFavorite(doctor.id),
                      ),
                      FilledButton(
                        onPressed: () => context.push(Routes.selectTimeSlot, extra: {
                          'doctorId': doctor.id,
                          'doctorName': doctor.fullName,
                          'doctorSpecialty': doctor.specialtyName,
                          'consultationPrice': doctor.consultationPrice,
                        }),
                        style: FilledButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                        ),
                        child: Text('Book', style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
