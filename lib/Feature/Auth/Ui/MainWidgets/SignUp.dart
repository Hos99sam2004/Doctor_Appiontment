import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/cubit/auth_cubit.dart'
    show AuthCubit;
import 'package:hossam_templete_for_apps/Feature/Auth/Ui/Widgets/Headers.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Ui/Widgets/SignUpCard.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: BlocProvider(
        create: (context) => sl<AuthCubit>(),
        child: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            color: colorScheme.surface,
            gradient: LinearGradient(
              colors: [
                colorScheme.primary.withOpacity(0.20),
                colorScheme.secondaryContainer.withOpacity(0.60),
                colorScheme.tertiaryContainer.withOpacity(0.35),
              ],
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  FadeInDown(
                    delay: Duration(milliseconds: 300),
                    child: const Header(),
                  ),
                  SizedBox(height: 24.h),
                  SignUpCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
