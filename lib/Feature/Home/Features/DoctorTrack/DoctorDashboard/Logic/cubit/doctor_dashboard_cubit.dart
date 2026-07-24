import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/cubit/doctor_dashboard_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/repo/repo.dart';

class DoctorDashboardCubit extends Cubit<DoctorDashboardState> {
  final DoctorDashboardRepo repo;

  DoctorDashboardCubit(this.repo) : super(const DoctorDashboardInitial());

  Future<void> getDashboard() async {
    emit(const DoctorDashboardLoading());
    try {
      final results = await Future.wait([
        repo.getDashboard(),
        repo.getTodayAppointments(),
      ]);

      final dashboard = results[0] as dynamic;
      final appointments = results[1] as dynamic;

      emit(
        DoctorDashboardSuccess(
          dashboard: dashboard,
          todayAppointments: appointments,
        ),
      );
    } catch (e) {
      emit(DoctorDashboardError(e.toString()));
    }
  }

  Future<void> refreshDashboard() async {
    try {
      final results = await Future.wait([
        repo.getDashboard(),
        repo.getTodayAppointments(),
      ]);

      final dashboard = results[0] as dynamic;
      final appointments = results[1] as dynamic;

      emit(
        DoctorDashboardSuccess(
          dashboard: dashboard,
          todayAppointments: appointments,
        ),
      );
    } catch (e) {
      emit(DoctorDashboardError(e.toString()));
    }
  }
}
