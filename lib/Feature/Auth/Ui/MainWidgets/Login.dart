import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/cubit/auth_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Ui/Widgets/Headers.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Ui/Widgets/LoginCard.dart';

class Login extends StatelessWidget {
  Login({super.key});

  final AuthCubit _cubit = sl<AuthCubit>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colorScheme.primary.withOpacity(0.10),
                colorScheme.secondaryContainer.withOpacity(0.45),
                colorScheme.surface,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                SizedBox(height: 150.h),
                FadeInDown(
                  delay: Duration(milliseconds: 300),
                  child: const Header(),
                ),
                SizedBox(height: 50.h),
                LoginCard(cubit: _cubit),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
