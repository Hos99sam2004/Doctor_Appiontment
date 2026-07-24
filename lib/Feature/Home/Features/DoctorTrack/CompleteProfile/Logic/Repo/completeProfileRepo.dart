import 'package:dartz/dartz.dart';
import 'package:hossam_templete_for_apps/Core/errors/exception.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Entity/DoctorEntity.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/models/specialties.dart';
import 'package:image_picker/image_picker.dart';

abstract class Completeprofilerepo {
  Future<Either<CustomException, List<SpecialtyModel>>>
  getDoctorSpecialization();
  Future<String> uploadDocumentFile({
    required XFile file,
    required String type,
  });

  Future<String> completeDoctorProfile(DoctorProfileEntity doctorProfile);
}
