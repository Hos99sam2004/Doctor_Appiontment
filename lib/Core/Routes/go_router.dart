import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Ui/MainWidgets/Login.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Ui/MainWidgets/DoctorAppointments.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Ui/MainWidgets/DoctorDashboard.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/cubit/complete_doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/UI/CompleteDoctorProfile.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/UI/Screens/UnderReviewPage.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Ui/MainWidgets/DoctorPatients.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Ui/MainWidgets/DoctorReviewsScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Ui/MainWidgets/DoctorSchedule.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Ui/MainWidgets/ElectronicPrescriptionScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Ui/MainWidgets/MedicalRecords.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Ui/MainWidgets/NotificationsScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Ui/MainWidgets/DoctorProfileScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Logic/cubit/home_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatienthomeScreen/UI/HomeScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/AllDoctors/UI/AllDoctorsScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/DoctorsDetails/UI/DoctorDetailScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/SelectTimeSlot/UI/SelectTimeSlotScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/SelectTimeSlot/UI/BookingSuccessScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/MyBookings/UI/MyBookingsScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Search/UI/Screens/PatientSearchScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Search/Logic/cubit/patient_search_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/UI/Screens/FilterScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/cubit/patient_filter_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/UI/Screens/FavoritesScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/Logic/cubit/patient_favorites_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/UI/Screens/PatientNotificationsScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/cubit/patient_notifications_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/UI/Screens/PatientProfileScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/Logic/cubit/patient_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/UI/Screens/EditProfileScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/Logic/cubit/edit_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/UI/Screens/PatientSettingsScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/Logic/cubit/patient_settings_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/UI/Screens/AddReviewScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/Logic/cubit/patient_reviews_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/UI/Screens/RescheduleAppointmentScreen.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/Logic/cubit/reschedule_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_home_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_doctors_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_bookings_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Onbording/Onboarding.dart';
import 'package:hossam_templete_for_apps/Feature/SplashScreens/Splash.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: Routes.splash,
      name: 'Splash',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),
    GoRoute(
      path: Routes.onboarding,
      name: 'Onboarding',
      builder: (BuildContext context, GoRouterState state) {
        return Onboarding();
      },
    ),
    GoRoute(
      path: Routes.login,
      name: 'Login',
      builder: (BuildContext context, GoRouterState state) {
        return Login();
      },
    ),
    GoRoute(
      path: Routes.patientHomeScreen,
      name: 'Home',
      builder: (BuildContext context, GoRouterState state) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<HomeCubit>()),
            BlocProvider(create: (_) => sl<PatientHomeCubit>()..loadHomeData()),
          ],
          child: PatientHomescreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.completeProfile,
      name: 'CompleteProfile',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (BuildContext context) => sl<CompleteDoctorProfileCubit>(),
          child: Completedoctorprofile(),
        );
      },
    ),
    GoRoute(
      path: Routes.underReview,
      name: 'underReview',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (BuildContext context) => sl<CompleteDoctorProfileCubit>(),
          child: UnderReviewPage(),
        );
      },
    ),
    GoRoute(
      path: Routes.doctorDashboard,
      name: 'doctorDashboard',
      builder: (BuildContext context, GoRouterState state) {
        return DoctorDashboard();
      },
    ),
    GoRoute(
      path: Routes.doctorSchedule,
      name: 'doctorSchedule',
      builder: (BuildContext context, GoRouterState state) {
        return const DoctorSchedule();
      },
    ),
    GoRoute(
      path: Routes.doctorAppointments,
      name: 'doctorAppointments',
      builder: (BuildContext context, GoRouterState state) {
        return const DoctorAppointments();
      },
    ),
    GoRoute(
      path: Routes.doctorPatients,
      name: 'doctorPatients',
      builder: (BuildContext context, GoRouterState state) {
        return const DoctorPatients();
      },
    ),
    GoRoute(
      path: Routes.medicalRecords,
      name: 'medicalRecords',
      builder: (BuildContext context, GoRouterState state) {
        return const MedicalRecords();
      },
    ),
    GoRoute(
      path: Routes.electronicPrescription,
      name: 'electronicPrescription',
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>?;
        return ElectronicPrescriptionScreen(
          appointmentId: extra?['appointmentId'],
          patientId: extra?['patientId'],
          patientName: extra?['patientName'],
        );
      },
    ),
    GoRoute(
      path: Routes.doctorReviews,
      name: 'doctorReviews',
      builder: (BuildContext context, GoRouterState state) {
        return const DoctorReviewsScreen();
      },
    ),
    GoRoute(
      path: Routes.notifications,
      name: 'notifications',
      builder: (BuildContext context, GoRouterState state) {
        return const NotificationsScreen();
      },
    ),
    GoRoute(
      path: Routes.doctorProfile,
      name: 'doctorProfile',
      builder: (BuildContext context, GoRouterState state) {
        return const DoctorProfileScreen();
      },
    ),
    GoRoute(
      path: Routes.allDoctors,
      name: 'allDoctors',
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>?;
        return BlocProvider(
          create: (_) => sl<PatientDoctorsCubit>(),
          child: AllDoctorsScreen(
            initialSpecialtyId: extra?['specialtyId'],
            initialSpecialtyName: extra?['specialtyName'],
          ),
        );
      },
    ),
    GoRoute(
      path: Routes.doctorDetail,
      name: 'doctorDetail',
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>?;
        final doctorId = extra?['doctorId'] ?? '';
        return BlocProvider(
          create: (_) => sl<PatientDoctorsCubit>(),
          child: DoctorDetailScreen(doctorId: doctorId),
        );
      },
    ),
    GoRoute(
      path: Routes.selectTimeSlot,
      name: 'selectTimeSlot',
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>?;
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<PatientDoctorsCubit>()),
            BlocProvider(create: (_) => sl<PatientBookingsCubit>()),
          ],
          child: SelectTimeSlotScreen(
            doctorId: extra?['doctorId'] ?? '',
            doctorName: extra?['doctorName'] ?? '',
            doctorSpecialty: extra?['doctorSpecialty'] ?? '',
            consultationPrice: (extra?['consultationPrice'] as num?)?.toDouble() ?? 150.0,
          ),
        );
      },
    ),
    GoRoute(
      path: Routes.bookingSuccess,
      name: 'bookingSuccess',
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>?;
        return BookingSuccessScreen(
          doctorName: extra?['doctorName'] ?? '',
          doctorSpecialty: extra?['doctorSpecialty'] ?? '',
          date: extra?['date'] ?? '',
          time: extra?['time'] ?? '',
          price: (extra?['price'] as num?)?.toDouble() ?? 0.0,
        );
      },
    ),
    GoRoute(
      path: Routes.myBookings,
      name: 'myBookings',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (_) => sl<PatientBookingsCubit>(),
          child: const MyBookingsScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.search,
      name: 'search',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (_) => sl<PatientSearchCubit>(),
          child: const PatientSearchScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.filter,
      name: 'filter',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (_) => sl<PatientFilterCubit>(),
          child: const FilterScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.favorites,
      name: 'favorites',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (_) => sl<PatientFavoritesCubit>(),
          child: const FavoritesScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.patientNotifications,
      name: 'patientNotifications',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (_) => sl<PatientNotificationsCubit>(),
          child: const PatientNotificationsScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.patientProfile,
      name: 'patientProfile',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (_) => sl<PatientProfileCubit>(),
          child: const PatientProfileScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.editProfile,
      name: 'editProfile',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (_) => sl<EditProfileCubit>(),
          child: const EditProfileScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.patientSettings,
      name: 'patientSettings',
      builder: (BuildContext context, GoRouterState state) {
        return BlocProvider(
          create: (_) => sl<PatientSettingsCubit>(),
          child: const PatientSettingsScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.addReview,
      name: 'addReview',
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>?;
        return BlocProvider(
          create: (_) => sl<PatientReviewsCubit>(),
          child: AddReviewScreen(
            doctorId: extra?['doctorId'] ?? '',
            doctorName: extra?['doctorName'] ?? '',
          ),
        );
      },
    ),
    GoRoute(
      path: Routes.rescheduleAppointment,
      name: 'rescheduleAppointment',
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>?;
        return BlocProvider(
          create: (_) => sl<RescheduleCubit>(),
          child: RescheduleAppointmentScreen(
            appointmentId: extra?['appointmentId'] ?? '',
            doctorId: extra?['doctorId'] ?? '',
            doctorName: extra?['doctorName'] ?? '',
          ),
        );
      },
    ),
  ],
);
