import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/AvailableSlotModel.dart';

class AvailableSlotsWidget extends StatelessWidget {
  final List<AvailableSlotModel> slots;
  final String dayOfWeek;

  const AvailableSlotsWidget({
    super.key,
    required this.slots,
    required this.dayOfWeek,
  });

  @override
  Widget build(BuildContext context) {
    final filteredSlots =
        slots.where((s) => s.dayOfWeek.toLowerCase() == dayOfWeek.toLowerCase()).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Generated Available Slots',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF0F172A),
              ),
            ),
            Text(
              '${filteredSlots.length} slots',
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1A56DB),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        if (filteredSlots.isEmpty)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Text(
              'No slots generated for this day.',
              style: TextStyle(
                fontSize: 13.sp,
                color: const Color(0xFF64748B),
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 10.h,
              childAspectRatio: 2.2,
            ),
            itemCount: filteredSlots.length,
            itemBuilder: (context, index) {
              final slot = filteredSlots[index];
              return Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: slot.isBooked
                      ? const Color(0xFFFEF2F2)
                      : const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: slot.isBooked
                        ? const Color(0xFFFCA5A5)
                        : const Color(0xFFBFDBFE),
                  ),
                ),
                child: Text(
                  slot.time,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                    color: slot.isBooked
                        ? const Color(0xFFEF4444)
                        : const Color(0xFF1A56DB),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
