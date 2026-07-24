import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Logic/Repo/HomeRepo.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._homerepo) : super(HomeInitial());

  static HomeCubit get(context) => BlocProvider.of(context);
  final Homerepo _homerepo;
  final ImagePicker _picker = ImagePicker();

  Map<String, dynamic>? userProfile;

  getProfile(context) {
    emit(HomeLoading());
    _homerepo
        .getProfile(context)
        .then((value) {
          emit(HomeSuccess(profile: value));
        })
        .catchError((error) {
          emit(HomeFailure(errMessage: error.toString()));
        });
  }

  UplaodAvatar() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 60,
      );

      if (pickedFile == null) return;
      emit(HomeUploadAvatarLoading());

      print("Picked file path: ${pickedFile.path}");

      File file = File(pickedFile.path);
      final userId = Supabase.instance.client.auth.currentUser!.id;

      // نداء الـ Repo لرفع الصورة وتحديث الداتا 👇
      final String publicUrl = await _homerepo.AddPhoto(
        userId: userId,
        imageFile: file,
      );

      // تحديث الداتا محلياً في الكيوبيت ليتغير الـ UI فوراً
      if (userProfile != null) {
        // userProfile!['avatar_url'] = publicUrl;
        userProfile = Map<String, dynamic>.from(userProfile!)..['avatar_url'] = publicUrl;
      }

      emit(HomeUploadAvatarSuccess(publicUrl));
      log('Avatar uploaded successfully. Public URL: $publicUrl');
    } catch (e) {
      emit(HomeUploadAvatarError(e.toString()));
      log('Error uploading avatar: $e');
    }
  }

}
