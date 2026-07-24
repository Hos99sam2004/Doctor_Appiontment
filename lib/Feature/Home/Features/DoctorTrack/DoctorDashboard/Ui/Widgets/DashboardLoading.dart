import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashboardLoading extends StatelessWidget {
  const DashboardLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Skeleton
          _buildSkeletonContainer(
            width: double.infinity,
            height: 160.h,
            borderRadius: 20.r,
          ),
          SizedBox(height: 24.h),

          // Statistics Skeleton Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14.w,
              mainAxisSpacing: 14.h,
              childAspectRatio: 1.4,
            ),
            itemCount: 4,
            itemBuilder: (context, index) => _buildSkeletonContainer(
              width: double.infinity,
              height: 100.h,
              borderRadius: 16.r,
            ),
          ),
          SizedBox(height: 24.h),

          // Quick Actions Skeleton Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 1.0,
            ),
            itemCount: 6,
            itemBuilder: (context, index) => _buildSkeletonContainer(
              width: double.infinity,
              height: 90.h,
              borderRadius: 16.r,
            ),
          ),
          SizedBox(height: 24.h),

          // Appointments Title Skeleton
          _buildSkeletonContainer(
            width: 140.w,
            height: 20.h,
            borderRadius: 6.r,
          ),
          SizedBox(height: 12.h),

          // Appointments Skeleton List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            separatorBuilder: (context, index) => SizedBox(height: 10.h),
            itemBuilder: (context, index) => _buildSkeletonContainer(
              width: double.infinity,
              height: 70.h,
              borderRadius: 16.r,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonContainer({
    required double width,
    required double height,
    required double borderRadius,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}
