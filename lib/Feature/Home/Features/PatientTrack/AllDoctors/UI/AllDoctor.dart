import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class DoctorsListScreen extends StatelessWidget {
  const DoctorsListScreen({super.key});

  final List<Map<String, String>> _doctors = const [
    {
      "name": "John Wilson",
      "spec": "Cardiology",
      "rating": "4.8",
      "distance": "1.0km",
      "image":
          "https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=400",
    },
    {
      "name": "Alexa Johnson",
      "spec": "Heart Sergon",
      "rating": "4.5",
      "distance": "1.8km",
      "image":
          "https://images.unsplash.com/photo-1594824476967-48c8b964273f?w=400",
    },
    {
      "name": "Tim Smith",
      "spec": "Microbiologist",
      "rating": "4.8",
      "distance": "800m",
      "image":
          "https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=400",
    },
    {
      "name": "Wade Warren",
      "spec": "Hematologists",
      "rating": "4.2",
      "distance": "2.0km",
      "image":
          "https://images.unsplash.com/photo-1622902046580-2b47f47f5471?w=400",
    },
    {
      "name": "Leslie Alexander",
      "spec": "Endocrinologists",
      "rating": "4.5",
      "distance": "3.0km",
      "image":
          "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=400",
    },
    {
      "name": "Jacob Jones",
      "spec": "Physoteriphist",
      "rating": "4.0",
      "distance": "3.2km",
      "image":
          "https://images.unsplash.com/photo-1582750433449-648ed127bb54?w=400",
    },
  ];

  bool _isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600;

  @override
  Widget build(BuildContext context) {
    final isTablet = _isTablet(context);
    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: _buildAppBar(context, s),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isTablet ? 700.w : double.infinity,
            ),
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              itemCount: _doctors.length,
              separatorBuilder: (_, __) => SizedBox(height: 16.h),
              itemBuilder: (context, index) =>
                  _doctorCard(context, _doctors[index], s),
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, S s) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppBar(
      backgroundColor: colorScheme.surface,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new,
          size: 20.sp,
          color: colorScheme.onSurface,
        ),
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      title: Text(
        s.popularDoctors,
        style: TextStyle(
          fontSize: 22.sp,
          fontWeight: FontWeight.w800,
          color: colorScheme.onSurface,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.more_vert,
            size: 24.sp,
            color: colorScheme.onSurface,
          ),
          onPressed: () {},
        ),
        SizedBox(width: 8.w),
      ],
    );
  }

  Widget _doctorCard(BuildContext context, Map<String, String> doc, S s) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Image.network(
              doc["image"]!,
              width: 90.w,
              height: 96.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 90.w,
                height: 96.h,
                color: colorScheme.surfaceContainerHighest,
                child: Icon(
                  Icons.person,
                  size: 36.sp,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        doc["name"]!,
                        style: TextStyle(
                          fontSize: 19.sp,
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    _ratingBadge(context, doc["rating"]!),
                  ],
                ),
                SizedBox(height: 6.h),
                Text(
                  doc["spec"]!,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16.sp,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      s.kmAway(doc["distance"]!),
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ratingBadge(BuildContext context, String rating) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, size: 14.sp, color: colorScheme.primary),
          SizedBox(width: 4.w),
          Text(
            rating,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
