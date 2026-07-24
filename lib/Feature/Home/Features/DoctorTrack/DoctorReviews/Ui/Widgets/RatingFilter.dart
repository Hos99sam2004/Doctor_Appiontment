import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RatingFilter extends StatelessWidget {
  final int selectedFilter;
  final ValueChanged<int> onSelectFilter;

  const RatingFilter({
    super.key,
    required this.selectedFilter,
    required this.onSelectFilter,
  });

  @override
  Widget build(BuildContext context) {
    final filters = [
      {'label': 'All', 'value': 0},
      {'label': '5 ★', 'value': 5},
      {'label': '4 ★', 'value': 4},
      {'label': '3 ★', 'value': 3},
      {'label': '2 ★', 'value': 2},
      {'label': '1 ★', 'value': 1},
    ];

    return SizedBox(
      height: 36.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final item = filters[index];
          final val = item['value'] as int;
          final isSelected = selectedFilter == val;

          return InkWell(
            onTap: () => onSelectFilter(val),
            borderRadius: BorderRadius.circular(20.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFF59E0B) : Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isSelected ? const Color(0xFFF59E0B) : Colors.grey.shade300,
                ),
              ),
              child: Text(
                item['label'] as String,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : const Color(0xFF475569),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
