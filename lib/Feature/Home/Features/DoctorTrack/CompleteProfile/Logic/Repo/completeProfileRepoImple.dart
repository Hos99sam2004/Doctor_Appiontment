import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:hossam_templete_for_apps/Core/errors/exception.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Entity/DoctorEntity.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Repo/completeProfileRepo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/models/doctor_profile_model.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/models/specialties.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Completeprofilerepoimple implements Completeprofilerepo {
  final SupabaseClient supabase;
  Completeprofilerepoimple({required this.supabase});

  @override
  Future<Either<CustomException, List<SpecialtyModel>>>
  getDoctorSpecialization() async {
    try {
      final response = await supabase.from('specialties').select();
      return Right(response.map((e) => SpecialtyModel.fromJson(e)).toList());
    } catch (e) {
      return Left(CustomException(errMessage: e.toString()));
    }
  }

  @override
  Future<String> completeDoctorProfile(
    DoctorProfileEntity doctorProfile,
  ) async {
    final model = DoctorProfileModel(entity: doctorProfile);

    final response = await supabase.rpc(
      'complete_doctor_profile',
      params: model.toJson(),
    );

    return response.toString();
  }

  @override
  Future<String> uploadDocumentFile({
    required XFile file,
    required String type,
  }) async {
    log("Start UploadDocumentFile");

    final userId = supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('المستخدم غير مسجل الدخول!');
    }

    final fileExtension = file.path.split('.').last;
    final fileName = 'DoctorDocuments/${userId}/$type.$fileExtension';

    log("fileExtension==$fileExtension");
    log("FileName==$fileName");
    final imagefile = File(file.path);
    log("imagefile==${imagefile.path}");
    // ب) رفع الملف
    await supabase.storage
        .from('Avatar_url')
        .upload(
          fileName,
          imagefile,
          fileOptions: const FileOptions(upsert: true),
        )
        .then((value) => print(value))
        .onError((error, stackTrace) {
          log(error.toString());
          throw Exception("Error:: ${error.toString()}");
        });

    log('Image uploaded successfully to Supabase Storage: $fileName');

    // ج) جلب الرابط المباشر للملف
    final publicUrl = Supabase.instance.client.storage
        .from('Avatar_url')
        .getPublicUrl(fileName);

    log('Image uploaded successfully to Supabase Storage: $publicUrl');

    return publicUrl;
  }
}
