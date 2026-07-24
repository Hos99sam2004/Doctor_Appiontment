import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/cubit/doctor_reviews_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/cubit/doctor_reviews_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Ui/Widgets/RatingFilter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Ui/Widgets/RatingSummary.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Ui/Widgets/ReviewCard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Ui/Widgets/ReviewsLoading.dart';

class DoctorReviewsScreen extends StatelessWidget {
  const DoctorReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DoctorReviewsCubit>()..getReviews(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: Text(
            'Patient Reviews',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0F172A),
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
        ),
        body: SafeArea(
          child: BlocBuilder<DoctorReviewsCubit, DoctorReviewsState>(
            builder: (context, state) {
              final cubit = context.read<DoctorReviewsCubit>();

              if (state is DoctorReviewsLoading ||
                  state is DoctorReviewsInitial) {
                return const ReviewsLoading();
              }

              if (state is DoctorReviewsError) {
                return ReviewsError(
                  message: state.message,
                  onRetry: cubit.refreshReviews,
                );
              }

              if (state is DoctorReviewsLoaded) {
                return RefreshIndicator(
                  onRefresh: cubit.refreshReviews,
                  color: const Color(0xFFF59E0B),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.all(16.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RatingSummary(
                                averageRating: state.averageRating,
                                totalReviews: state.totalReviews,
                                distribution: state.ratingDistribution,
                              ),
                              SizedBox(height: 16.h),
                              RatingFilter(
                                selectedFilter: state.selectedFilter,
                                onSelectFilter: (val) =>
                                    cubit.filterByRating(val),
                              ),
                              SizedBox(height: 12.h),
                              Text(
                                '${state.filteredReviews.length} Reviews',
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                              SizedBox(height: 10.h),
                            ],
                          ),
                        ),
                      ),
                      if (state.filteredReviews.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.all(32.r),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.rate_review_outlined,
                                    size: 48.r,
                                    color: Colors.grey.shade400,
                                  ),
                                  SizedBox(height: 12.h),
                                  Text(
                                    'No reviews match this filter',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: const Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      else
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 32.h),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) => Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: ReviewCard(
                                  review: state.filteredReviews[index],
                                ),
                              ),
                              childCount: state.filteredReviews.length,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
