import 'dart:io';

abstract class EditProfileRepo {
  Future<Map<String, dynamic>> getCurrentProfile();
  Future<void> updateProfile({
    required String fullName,
    required String phone,
    File? imageFile,
  });
}
