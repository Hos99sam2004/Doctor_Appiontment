import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientSpecialtyModel.dart';

class SpecialtyCategoryCard extends StatelessWidget {
  final PatientSpecialtyModel specialty;
  final bool isSelected;
  final VoidCallback? onTap;

  const SpecialtyCategoryCard({
    super.key,
    required this.specialty,
    this.isSelected = false,
    this.onTap,
  });

  String _emojiFor(String name) {
    final n = name.toLowerCase();
    if (n.contains('cardio') || n.contains('heart')) return '❤️';
    if (n.contains('neuro') || n.contains('brain')) return '🧠';
    if (n.contains('ortho') || n.contains('bone')) return '🦴';
    if (n.contains('derm') || n.contains('skin')) return '🧴';
    if (n.contains('eye') || n.contains('ophthal')) return '👁️';
    if (n.contains('pedia') || n.contains('child')) return '🧒';
    if (n.contains('dent')) return '🦷';
    if (n.contains('psych') || n.contains('mental')) return '🧘';
    if (n.contains('gynec') || n.contains('obstet')) return '🌸';
    if (n.contains('endo')) return '🔬';
    return '🩺';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 90.w,
        height: 110.h,
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary : colorScheme.surface,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: isSelected ? colorScheme.primary : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: colorScheme.primary.withOpacity(0.25), blurRadius: 8, offset: const Offset(0, 4))]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_emojiFor(specialty.name), style: TextStyle(fontSize: 30.sp)),
            SizedBox(height: 8.h),
            Text(
              specialty.name,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
