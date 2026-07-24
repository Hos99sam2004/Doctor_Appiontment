import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/models/DoctorDashboardModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/models/TodayAppointmentModel.dart';

abstract class DoctorDashboardState {
  const DoctorDashboardState();
}

class DoctorDashboardInitial extends DoctorDashboardState {
  const DoctorDashboardInitial();
}

class DoctorDashboardLoading extends DoctorDashboardState {
  const DoctorDashboardLoading();
}

class DoctorDashboardSuccess extends DoctorDashboardState {
  final DoctorDashboardModel dashboard;
  final List<TodayAppointmentModel> todayAppointments;

  const DoctorDashboardSuccess({
    required this.dashboard,
    required this.todayAppointments,
  });
}

class DoctorDashboardError extends DoctorDashboardState {
  final String errMessage;

  const DoctorDashboardError(this.errMessage);
}
