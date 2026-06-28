import 'package:hossam_templete_for_apps/Core/Services/Prefs.dart';
import 'package:get_it/get_it.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/cubit/auth_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/repo/repo.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/repo/repoimplemention.dart';
import 'package:hossam_templete_for_apps/Feature/cubit/main_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

void setupSL() {
  sl.registerSingleton<Prefs>(Prefs());
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  sl.registerLazySingleton<Repo>(
    () => Repoimplemention(subabase: sl<SupabaseClient>()),
  );
  sl.registerFactory(() => AuthCubit(sl<Repo>()));
  sl.registerLazySingleton<MainCubit>(() => MainCubit());
}
