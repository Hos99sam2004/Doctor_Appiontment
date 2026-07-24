import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/cubit/patient_filter_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/models/FilterOptionsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/repo/filter_repo.dart';

class PatientFilterCubit extends Cubit<PatientFilterState> {
  final FilterRepo repo;

  PatientFilterCubit(this.repo) : super(PatientFilterInitial(FilterOptionsModel()));

  void updateOptions(FilterOptionsModel options) {
    emit(PatientFilterInitial(options));
  }

  void applyFilter(FilterOptionsModel options) async {
    emit(PatientFilterLoading());
    try {
      final results = await repo.applyFilter(options);
      emit(PatientFilterSuccess(options: options, results: results));
    } catch (e) {
      emit(PatientFilterError(e.toString()));
    }
  }

  void resetFilter() {
    emit(PatientFilterInitial(FilterOptionsModel()));
  }
}
