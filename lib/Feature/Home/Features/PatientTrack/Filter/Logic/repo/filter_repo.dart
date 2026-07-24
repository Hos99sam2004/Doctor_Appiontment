import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/models/FilterOptionsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';

abstract class FilterRepo {
  Future<List<PatientDoctorModel>> applyFilter(FilterOptionsModel options);
}
