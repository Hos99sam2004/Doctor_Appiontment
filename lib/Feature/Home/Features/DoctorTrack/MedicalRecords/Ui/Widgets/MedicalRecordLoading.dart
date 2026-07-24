import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MedicalRecordLoading extends StatefulWidget {
  const MedicalRecordLoading({super.key});
  @override
  State<MedicalRecordLoading> createState() => _MedicalRecordLoadingState();
}

class _MedicalRecordLoadingState extends State<MedicalRecordLoading>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _shimmerBox({double? width, double height = 14}) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, __) => Opacity(
        opacity: _animation.value,
        child: Container(
          width: width,
          height: height.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(6.r),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16.r),
      itemCount: 5,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (_, __) => Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              AnimatedBuilder(
                animation: _animation,
                builder: (_, __) => Opacity(
                  opacity: _animation.value,
                  child: CircleAvatar(radius: 22.r, backgroundColor: Colors.grey.shade300),
                ),
              ),
              SizedBox(width: 12.w),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _shimmerBox(width: 120.w, height: 14),
                SizedBox(height: 6.h),
                _shimmerBox(width: 80.w, height: 11),
              ]),
            ]),
            SizedBox(height: 12.h),
            _shimmerBox(height: 12),
            SizedBox(height: 6.h),
            _shimmerBox(width: 200.w, height: 12),
          ],
        ),
      ),
    );
  }
}
