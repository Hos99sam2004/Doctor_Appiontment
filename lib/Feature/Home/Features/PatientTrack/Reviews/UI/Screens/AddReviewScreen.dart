import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/Logic/cubit/patient_reviews_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/Logic/cubit/patient_reviews_state.dart';

class AddReviewScreen extends StatefulWidget {
  final String doctorId;
  final String doctorName;

  const AddReviewScreen({
    super.key,
    required this.doctorId,
    required this.doctorName,
  });

  @override
  State<AddReviewScreen> createState() => _AddReviewScreenState();
}

class _AddReviewScreenState extends State<AddReviewScreen> {
  double _rating = 5.0;
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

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
        title: Text('Write a Review', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface)),
      ),
      body: BlocConsumer<PatientReviewsCubit, PatientReviewsState>(
        listener: (context, state) {
          if (state is PatientReviewSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Review submitted successfully!'), backgroundColor: Colors.green),
            );
            Navigator.of(context).pop();
          }
          if (state is PatientReviewsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: colorScheme.error),
            );
          }
        },
        builder: (context, state) {
          final isSubmitting = state is PatientReviewSubmitting;

          return SingleChildScrollView(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                Text(
                  'How was your experience with Dr. ${widget.doctorName}?',
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: colorScheme.onSurface),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final starIndex = index + 1;
                    return IconButton(
                      icon: Icon(
                        starIndex <= _rating ? Icons.star_rounded : Icons.star_border_rounded,
                        color: Colors.amber,
                        size: 38.sp,
                      ),
                      onPressed: () => setState(() => _rating = starIndex.toDouble()),
                    );
                  }),
                ),
                SizedBox(height: 24.h),
                TextField(
                  controller: _commentController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: 'Write your review here...',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.r)),
                  ),
                ),
                SizedBox(height: 32.h),
                FilledButton(
                  onPressed: isSubmitting
                      ? null
                      : () {
                          context.read<PatientReviewsCubit>().submitReview(
                                doctorId: widget.doctorId,
                                rating: _rating,
                                comment: _commentController.text.trim(),
                              );
                        },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 54.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  ),
                  child: isSubmitting
                      ? SizedBox(width: 22.w, height: 22.h, child: CircularProgressIndicator(color: colorScheme.onPrimary, strokeWidth: 2))
                      : Text('Submit Review', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
