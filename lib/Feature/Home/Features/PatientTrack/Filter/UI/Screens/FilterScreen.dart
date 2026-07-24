import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/cubit/patient_filter_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/cubit/patient_filter_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/models/FilterOptionsModel.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  double _minRating = 0.0;
  double _maxPrice = 500.0;
  String? _selectedGender;
  bool _availableToday = false;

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
        title: Text('Filter Doctors', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface)),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _minRating = 0.0;
                _maxPrice = 500.0;
                _selectedGender = null;
                _availableToday = false;
              });
              context.read<PatientFilterCubit>().resetFilter();
            },
            child: Text('Reset', style: TextStyle(color: colorScheme.error, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Minimum Rating', colorScheme),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [1.0, 2.0, 3.0, 4.0, 4.5].map((rating) {
                final isSelected = _minRating == rating;
                return ChoiceChip(
                  label: Text('⭐ $rating+'),
                  selected: isSelected,
                  selectedColor: colorScheme.primary,
                  labelStyle: TextStyle(
                    color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (selected) {
                    setState(() => _minRating = selected ? rating : 0.0);
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 28.h),
            _buildSectionHeader('Max Consultation Price (EGP)', colorScheme),
            SizedBox(height: 8.h),
            Text(
              'Up to EGP ${_maxPrice.toStringAsFixed(0)}',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: colorScheme.primary),
            ),
            Slider(
              value: _maxPrice,
              min: 50.0,
              max: 1000.0,
              divisions: 19,
              activeColor: colorScheme.primary,
              label: 'EGP ${_maxPrice.toStringAsFixed(0)}',
              onChanged: (val) => setState(() => _maxPrice = val),
            ),
            SizedBox(height: 24.h),
            _buildSectionHeader('Gender', colorScheme),
            SizedBox(height: 12.h),
            Row(
              children: [
                _buildGenderChip('Male', colorScheme),
                SizedBox(width: 12.w),
                _buildGenderChip('Female', colorScheme),
              ],
            ),
            SizedBox(height: 24.h),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('Available Today', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
              subtitle: Text('Show doctors with slots open today', style: TextStyle(fontSize: 13.sp, color: colorScheme.onSurfaceVariant)),
              value: _availableToday,
              activeColor: colorScheme.primary,
              onChanged: (val) => setState(() => _availableToday = val),
            ),
            SizedBox(height: 40.h),
            BlocConsumer<PatientFilterCubit, PatientFilterState>(
              listener: (context, state) {
                if (state is PatientFilterSuccess) {
                  Navigator.of(context).pop();
                }
              },
              builder: (context, state) {
                final isLoading = state is PatientFilterLoading;
                return FilledButton(
                  onPressed: isLoading
                      ? null
                      : () {
                          final options = FilterOptionsModel(
                            minRating: _minRating,
                            maxPrice: _maxPrice,
                            gender: _selectedGender,
                            availableToday: _availableToday,
                          );
                          context.read<PatientFilterCubit>().applyFilter(options);
                        },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 54.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  ),
                  child: isLoading
                      ? SizedBox(width: 22.w, height: 22.h, child: CircularProgressIndicator(color: colorScheme.onPrimary, strokeWidth: 2))
                      : Text('Apply Filter', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, ColorScheme colorScheme) {
    return Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface));
  }

  Widget _buildGenderChip(String gender, ColorScheme colorScheme) {
    final isSelected = _selectedGender == gender;
    return ChoiceChip(
      label: Text(gender),
      selected: isSelected,
      selectedColor: colorScheme.primary,
      labelStyle: TextStyle(
        color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (selected) {
        setState(() => _selectedGender = selected ? gender : null);
      },
    );
  }
}
