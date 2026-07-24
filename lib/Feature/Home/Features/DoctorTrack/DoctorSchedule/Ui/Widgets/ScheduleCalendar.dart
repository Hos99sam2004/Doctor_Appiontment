import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleCalendar extends StatelessWidget {
  final String selectedDay;
  final ValueChanged<String> onDaySelected;

  const ScheduleCalendar({
    super.key,
    required this.selectedDay,
    required this.onDaySelected,
  });

  static const List<Map<String, String>> days = [
    {'name': 'Monday', 'short': 'Mon'},
    {'name': 'Tuesday', 'short': 'Tue'},
    {'name': 'Wednesday', 'short': 'Wed'},
    {'name': 'Thursday', 'short': 'Thu'},
    {'name': 'Friday', 'short': 'Fri'},
    {'name': 'Saturday', 'short': 'Sat'},
    {'name': 'Sunday', 'short': 'Sun'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Working Day',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF0F172A),
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 64.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: days.length,
            separatorBuilder: (_, __) => SizedBox(width: 8.w),
            itemBuilder: (context, index) {
              final day = days[index];
              final isSelected = day['name'] == selectedDay;

              return GestureDetector(
                onTap: () => onDaySelected(day['name']!),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 58.w,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF1A56DB)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF1A56DB)
                          : Colors.grey.shade200,
                      width: 1.5.w,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: const Color(0xFF1A56DB).withOpacity(0.3),
                              blurRadius: 8.r,
                              offset: Offset(0, 4.h),
                            )
                          ]
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        day['short']!,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF0F172A),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Container(
                        width: 6.r,
                        height: 6.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? Colors.white
                              : Colors.transparent,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
