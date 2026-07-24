import 'package:hossam_templete_for_apps/Core/Services/Prefs.dart';
import 'package:get_it/get_it.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/cubit/auth_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/repo/repoimplemention.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/cubit/doctor_dashboard_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Repo/completeProfileRepo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Repo/completeProfileRepoImple.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/cubit/complete_doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/cubit/doctor_appointments_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/cubit/doctor_patients_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/cubit/doctor_reviews_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorReviews/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/cubit/doctor_schedule_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/cubit/electronic_prescription_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/cubit/medical_records_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/cubit/notifications_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/cubit/doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Logic/Repo/HomeRepoImple.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Logic/cubit/home_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Logic/Repo/HomeRepo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_home_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_doctors_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_bookings_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/repo/repo.dart' as patient_repo;
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/repo/repoimplementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Search/Logic/repo/search_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Search/Logic/repoimplementation/search_repo_implementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Search/Logic/cubit/patient_search_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/repo/filter_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/repoimplementation/filter_repo_implementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/cubit/patient_filter_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/Logic/repo/favorites_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/Logic/repoimplementation/favorites_repo_implementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Favorites/Logic/cubit/patient_favorites_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/repo/patient_notifications_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/repoimplementation/patient_notifications_repo_implementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/cubit/patient_notifications_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/Logic/repo/patient_profile_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/Logic/repoimplementation/patient_profile_repo_implementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/Logic/cubit/patient_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/Logic/repo/edit_profile_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/Logic/repoimplementation/edit_profile_repo_implementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/Logic/cubit/edit_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/Logic/repo/patient_settings_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/Logic/repoimplementation/patient_settings_repo_implementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/Logic/cubit/patient_settings_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/Logic/repo/patient_reviews_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/Logic/repoimplementation/patient_reviews_repo_implementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Reviews/Logic/cubit/patient_reviews_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/Logic/repo/reschedule_repo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/Logic/repoimplementation/reschedule_repo_implementation.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/Logic/cubit/reschedule_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/cubit/main_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

void setupSL() {
  // Singletons (المكتبات والخدمات العامة)
  sl.registerSingleton<Prefs>(Prefs());
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  // Repositories (المستودعات)
  sl.registerLazySingleton<Repo>(
    () => Repoimplemention(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<Homerepo>(
    () => Homerepoimple(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<Completeprofilerepo>(
    () => Completeprofilerepoimple(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<DoctorDashboardRepo>(
    () => DoctorDashboardRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<DoctorScheduleRepo>(
    () => DoctorScheduleRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<DoctorAppointmentsRepo>(
    () => DoctorAppointmentsRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<DoctorPatientsRepo>(
    () => DoctorPatientsRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<MedicalRecordsRepo>(
    () => MedicalRecordsRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<ElectronicPrescriptionRepo>(
    () => ElectronicPrescriptionRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<DoctorReviewsRepo>(
    () => DoctorReviewsRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<NotificationsRepo>(
    () => NotificationsRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<DoctorProfileRepo>(
    () => DoctorProfileRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<patient_repo.PatientRepo>(
    () => PatientRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<SearchRepo>(
    () => SearchRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<FilterRepo>(
    () => FilterRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<FavoritesRepo>(
    () => FavoritesRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<PatientNotificationsRepo>(
    () => PatientNotificationsRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<PatientProfileRepo>(
    () => PatientProfileRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<EditProfileRepo>(
    () => EditProfileRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<PatientSettingsRepo>(
    () => PatientSettingsRepoImplementation(),
  );
  sl.registerLazySingleton<PatientReviewsRepo>(
    () => PatientReviewsRepoImplementation(supabase: sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<RescheduleRepo>(
    () => RescheduleRepoImplementation(supabase: sl<SupabaseClient>()),
  );

  // Cubits / Blocs (متحكمات الحالة)
  sl.registerFactory(() => AuthCubit(sl<Repo>()));
  sl.registerLazySingleton<MainCubit>(() => MainCubit());
  sl.registerFactory(() => HomeCubit(sl<Homerepo>()));
  sl.registerFactory(
    () => CompleteDoctorProfileCubit(sl<Homerepo>(), sl<Completeprofilerepo>()),
  );
  sl.registerFactory(() => DoctorDashboardCubit(sl<DoctorDashboardRepo>()));
  sl.registerFactory(() => DoctorScheduleCubit(sl<DoctorScheduleRepo>()));
  sl.registerFactory(
    () => DoctorAppointmentsCubit(sl<DoctorAppointmentsRepo>()),
  );
  sl.registerFactory(() => DoctorPatientsCubit(sl<DoctorPatientsRepo>()));
  sl.registerFactory(() => MedicalRecordsCubit(sl<MedicalRecordsRepo>()));
  sl.registerFactory(() => ElectronicPrescriptionCubit(sl<ElectronicPrescriptionRepo>()));
  sl.registerFactory(() => DoctorReviewsCubit(sl<DoctorReviewsRepo>()));
  sl.registerFactory(() => NotificationsCubit(sl<NotificationsRepo>()));
  sl.registerFactory(() => DoctorProfileCubit(sl<DoctorProfileRepo>()));
  sl.registerFactory(() => PatientHomeCubit(sl<patient_repo.PatientRepo>()));
  sl.registerFactory(() => PatientDoctorsCubit(sl<patient_repo.PatientRepo>()));
  sl.registerFactory(() => PatientBookingsCubit(sl<patient_repo.PatientRepo>()));
  sl.registerFactory(() => PatientSearchCubit(sl<SearchRepo>()));
  sl.registerFactory(() => PatientFilterCubit(sl<FilterRepo>()));
  sl.registerFactory(() => PatientFavoritesCubit(sl<FavoritesRepo>()));
  sl.registerFactory(() => PatientNotificationsCubit(sl<PatientNotificationsRepo>()));
  sl.registerFactory(() => PatientProfileCubit(sl<PatientProfileRepo>()));
  sl.registerFactory(() => EditProfileCubit(sl<EditProfileRepo>()));
  sl.registerFactory(() => PatientSettingsCubit(sl<PatientSettingsRepo>()));
  sl.registerFactory(() => PatientReviewsCubit(sl<PatientReviewsRepo>()));
  sl.registerFactory(() => RescheduleCubit(sl<RescheduleRepo>()));
}
