import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Core/errors/exception.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Controllers/CompleteProfileController.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Entity/DoctorEntity.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/Repo/completeProfileRepo.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/models/UploadedFilesModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/Logic/models/specialties.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/UI/Screens/ClinicInfoPage.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/UI/Screens/DocumentsPage.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/UI/Screens/IntroPage.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/UI/Screens/Personal_Info.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/UI/Screens/SubmittedPage.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/CompleteProfile/UI/Screens/professional_Info.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Logic/Repo/HomeRepo.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'complete_doctor_profile_state.dart';

class CompleteDoctorProfileCubit extends Cubit<CompleteDoctorProfileState> {
  final Homerepo _homerepo;
  final Completeprofilerepo _completeProfileRepo; // إضافة متغير للمستودع الجديد
  CompleteDoctorProfileCubit(this._homerepo, this._completeProfileRepo)
    : super(CompleteDoctorProfileInitial());
  static CompleteDoctorProfileCubit get(context) => BlocProvider.of(context);
  final PageController controller = PageController();
  final GlobalKey<FormState> personalInfoFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> professionalInfoFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> clinicInfoFormKey = GlobalKey<FormState>();
  int index = 0;
  final ImagePicker _picker = ImagePicker();
  List<SpecialtyModel> specialties = [];
  Map<String, dynamic>? doctorProfile;
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  final profilecontrollers = CompleteprofileController();
  String? selectedSpecialtyId;
  String? selectedCity;
  final supabase = Supabase.instance.client;

  double? latitude;
  double? longitude;
  bool _isPickingImage = false;

  XFile? medicalLicense;
  // String? medicalLicenseUrl;

  XFile? nationalId;
  // String? nationalIdUrl;

  XFile? graduationCertificate;
  // String? certificateUrl;

  bool documentsConfirmed = false;

  void goTo(int i) {
    try {
      index = i;
      emit(ChangeIndex());
      controller.animateToPage(
        i,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } on CustomException catch (e) {
      log("An ERRor : $e");
    }
  }

  void next() {
    if (index < pages.length - 1) {
      log("Moving to next index: ${index + 1}");
      goTo(index + 1);
    }
  }

  void back() {
    if (index > 0) goTo(index - 1);
  }

  bool validateCurrentPage() {
    bool isValid = true;
    switch (index) {
      case 1:
        isValid = personalInfoFormKey.currentState?.validate() ?? false;
        break;
      case 2:
        isValid = professionalInfoFormKey.currentState?.validate() ?? false;
        break;
      case 3:
        isValid = clinicInfoFormKey.currentState?.validate() ?? false;
        break;
      default:
        isValid = true;
    }
    if (!isValid && autovalidateMode == AutovalidateMode.disabled) {
      changeAutoValidateMode();
    }
    return isValid;
  }

  late final List<Widget> pages = [
    IntroPage(onStart: next),
    PersonalInfoPage(
      controllers: profilecontrollers,
      formKey: personalInfoFormKey,
    ),
    ProfessionalInfoPage(
      controllers: profilecontrollers,
      formKey: professionalInfoFormKey,
    ),
    ClinicInfoPage(controllers: profilecontrollers, formKey: clinicInfoFormKey),
    DocumentsPage(onSubmit: submitProfileAndContinue),
    SubmittedPage(),
  ];

  getDoctorProfile(context) {
    emit(CompleteProfileLoading());
    _homerepo
        .getProfile(context)
        .then((value) {
          doctorProfile = value;
          emit(CompleteProfileSuccess(profile: value));
        })
        .catchError((error) {
          emit(CompleteProfileFailure(errMessage: error.toString()));
        });
  }

  uploadDoctorAvatar() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 60,
      );

      if (pickedFile == null) return;

      emit(CompleteProfileUploadAvatarLoading());

      print("Picked doctor file path: ${pickedFile.path}");

      File file = File(pickedFile.path);
      final userId = Supabase.instance.client.auth.currentUser!.id;

      // استخدام نفس دالة الـ Repo المشتركة دون تكرار كود الـ Supabase
      final String publicUrl = await _homerepo.AddPhoto(
        userId: userId,
        imageFile: file,
      );

      // تحديث البيانات محلياً فوراً لتنعكس في شاشة الطبيب
      if (doctorProfile != null) {
        doctorProfile = Map<String, dynamic>.from(doctorProfile!)
          ..['avatar_url'] = publicUrl;
      }

      emit(CompleteProfileUploadAvatarSuccess(publicUrl));
      log('Doctor Avatar uploaded successfully. Public URL: $publicUrl');
    } catch (e) {
      emit(CompleteProfileUploadAvatarError(e.toString()));
      log('Error uploading doctor avatar: $e');
    }
  }

  getSpecialization() async {
    emit(SpecializationsLoading());

    // 1. استدعاء الدالة القادمة من الـ Repo
    final result = await _completeProfileRepo.getDoctorSpecialization();

    // 2. تفكيك النتيجة باستخدام fold 👇
    result.fold(
      (exception) {
        // إذا رجع Left (خطأ)
        emit(SpecializationsFailure(errMessage: exception.errMessage));
      },
      (specialtiesList) {
        // إذا رجع Right (نجاح والداتا وصلت)
        specialties = specialtiesList; // تخزين القائمة محلياً
        emit(SpecializationsSuccess(specialties: specialtiesList));
      },
    );
  }

  Future<void> submitProfile(DoctorProfileEntity entity) async {
    emit(finalCompleteProfileLoading());
    try {
      final doctorId = await _completeProfileRepo.completeDoctorProfile(entity);

      emit(finalCompleteProfileSuccess(doctorId));
    } catch (e) {
      emit(finalCompleteProfileError(e.toString()));
    }
  }

  void setDocumentsConfirmed(bool value) {
    documentsConfirmed = value;
    emit(DocumentsUpdated());
  }

  Future<void> pickMedicalLicense() async {
    if (_isPickingImage) return;
    _isPickingImage = true;
    try {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (file == null) return;
      medicalLicense = file;
      emit(DocumentsUpdated());
    } catch (e) {
      log('Error picking medical license: $e');
    } finally {
      _isPickingImage = false;
    }
  }

  Future<void> pickNationalId() async {
    if (_isPickingImage) return;
    _isPickingImage = true;
    try {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (file == null) return;
      nationalId = file;
      emit(DocumentsUpdated());
    } catch (e) {
      log('Error picking national id: $e');
    } finally {
      _isPickingImage = false;
    }
  }

  Future<void> pickGraduationCertificate() async {
    if (_isPickingImage) return;
    _isPickingImage = true;
    try {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (file == null) return;
      graduationCertificate = file;
      emit(DocumentsUpdated());
    } catch (e) {
      log('Error picking graduation certificate: $e');
    } finally {
      _isPickingImage = false;
    }
  }

  Future<UploadedFilesModel> uploadFiles() async {
    final medicalLicenseUrl = medicalLicense == null
        ? null
        : await _completeProfileRepo.uploadDocumentFile(
            file: medicalLicense!,
            type: 'medical_license',
          );

    final nationalIdUrl = nationalId == null
        ? null
        : await _completeProfileRepo.uploadDocumentFile(
            file: nationalId!,
            type: 'national_id',
          );

    final certificateUrl = graduationCertificate == null
        ? null
        : await _completeProfileRepo.uploadDocumentFile(
            file: graduationCertificate!,
            type: 'graduation_certificate',
          );

    return UploadedFilesModel(
      avatarUrl: doctorProfile?['avatar_url'] ?? '',
      medicalLicenseUrl: medicalLicenseUrl,
      nationalIdUrl: nationalIdUrl,
      certificateUrl: certificateUrl,
    );
  }

  bool validateData() {
    if (!documentsConfirmed) {
      emit(finalCompleteProfileError('Please confirm document accuracy.'));
      return false;
    }

    if (medicalLicense == null) {
      emit(finalCompleteProfileError('Medical License Required'));
      return false;
    }

    if (selectedSpecialtyId == null) {
      emit(finalCompleteProfileError('Choose Specialty'));
      return false;
    }

    return true;
  }

  DoctorProfileEntity buildEntity(UploadedFilesModel files) {
    return DoctorProfileEntity(
      fullName: profilecontrollers.fullName.text.trim(),
      phone: profilecontrollers.doctorPhone.text.trim(),
      avatarUrl: files.avatarUrl ?? '',
      specialtyId: selectedSpecialtyId ?? '',
      licenseNumber: profilecontrollers.licenseNumber.text.trim(),
      experienceYears:
          int.tryParse(profilecontrollers.experienceYears.text.trim()) ?? 0,
      consultationPrice:
          double.tryParse(profilecontrollers.consultationPrice.text.trim()) ??
          0.0,
      about: profilecontrollers.about.text.trim(),
      clinicName: profilecontrollers.clinicName.text.trim(),
      clinicPhone: profilecontrollers.clinicPhone.text.trim(),
      address: profilecontrollers.clinicAddress.text.trim(),
      city: profilecontrollers.clinicCity.text.trim(),
      latitude: latitude ?? 0.0,
      longitude: longitude ?? 0.0,
      medicalLicenseUrl: files.medicalLicenseUrl ?? "",
      nationalIdUrl: files.nationalIdUrl ?? "",
      certificateUrl: files.certificateUrl ?? "",
    );
  }

  Future<void> submitProfileAndContinue() async {
    if (!validateData()) {
      return;
    }

    final uploadedFiles = await uploadFiles();

    final entity = buildEntity(uploadedFiles);

    await submitProfile(entity);
    // if (state is finalCompleteProfileSuccess) {
    //   next();
    // }
  }

  void changeAutoValidateMode() {
    autovalidateMode = autovalidateMode == AutovalidateMode.disabled
        ? AutovalidateMode.always
        : AutovalidateMode.disabled;
    emit(AuthChangeValidateMode());
  }
}
