import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PatientStatistics extends StatelessWidget {
  final int total;
  final int active;
  final int newThisMonth;

  const PatientStatistics({
    super.key,
    required this.total,
    required this.active,
    required this.newThisMonth,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _StatCard(label: 'Total', value: total.toString(), color: const Color(0xFF1A56DB), bgColor: const Color(0xFFEFF6FF), icon: Icons.people_alt_rounded)),
        SizedBox(width: 10.w),
        Expanded(child: _StatCard(label: 'Active', value: active.toString(), color: const Color(0xFF10B981), bgColor: const Color(0xFFECFDF5), icon: Icons.check_circle_outline_rounded)),
        SizedBox(width: 10.w),
        Expanded(child: _StatCard(label: 'New Month', value: newThisMonth.toString(), color: const Color(0xFFF59E0B), bgColor: const Color(0xFFFFFBEB), icon: Icons.person_add_alt_rounded)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color bgColor;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.bgColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8.r, offset: Offset(0, 3.h))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10.r)),
            child: Icon(icon, color: color, size: 18.r),
          ),
          SizedBox(height: 10.h),
          Text(value, style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
          SizedBox(height: 2.h),
          Text(label, style: TextStyle(fontSize: 11.sp, color: const Color(0xFF64748B), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
