import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hossam_templete_for_apps/Core/utils/CustomWidgets/SnakeBar.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Logic/Repo/HomeRepo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Homerepoimple implements Homerepo {
  final SupabaseClient supabase;

  Homerepoimple({required this.supabase});
  @override
  Future<Map<String, dynamic>> getProfile(dynamic context) async {
    try {
      final response = await supabase
          .from('profiles')
          .select()
          .eq('id', supabase.auth.currentUser!.id)
          .single();
      return response;
    } catch (e) {
      print('Error fetching profile: $e');
      showSnackBar(
        context,
        'Error fetching profile: $e',
        color: Colors.red[400]!,
      );
      return {'error': 'Error fetching profile: $e'};
    }
  }

  @override
  Future<String> AddPhoto({
    required File imageFile,
    required String userId,
  }) async {
    // // 1. استخراج صيغة الصورة (png, jpg, إلخ)
    // final fileExtension = imageFile.path.split('.').last;
    // // 2. تحديث المسار: اسم الفولدر / اسم الصورة
    // // هنا حددنا فولدر UserImage وجواه اسم الصورة هيكون الـ userId بتاع المستخدم
    // final fileName = 'User_Image/$userId.$fileExtension';
    // // 3. اسم الباكت عندك هو 'Avatar_Url'
    // await supabase.storage
    //     .from('Avatar_url')
    //     .upload(
    //       fileName,
    //       imageFile,
    //       fileOptions: const FileOptions(
    //         upsert: true,
    //       ), // عشان لو رفع قبل كده يستبدلها وميعملش كراش
    //     );
    // print('Image uploaded successfully to Supabase Storage: $fileName');
    // // 4. جلب الرابط العام من نفس الباكت والمسار
    // final String publicUrl = supabase.storage
    //     .from('Avatar_url')
    //     .getPublicUrl(fileName);
    // // 5. تحديث جدول الـ profiles برابط الصورة الجديد
    // await supabase
    //     .from('profiles')
    //     .update({'avatar_url': publicUrl})
    //     .eq('id', userId)
    //     .then((_) {
    //       log('Profile updated with new avatar URL: $publicUrl');
    //     });
    // // print('Profile updated with new avatar URL: $publicUrl');
    // return publicUrl;
    final fileExtension = imageFile.path.split('.').last;
    final fileName = 'User_Image/$userId.$fileExtension';

    try {
      // 1. خطوة التنظيف: مسح أي صورة قديمة لليوزر ده داخل فولدر User_Image
      // بنجيب قائمة الملفات وبنمسح اللي بيبدأ بـ الـ userId
      final List<FileObject> files = await supabase.storage
          .from('Avatar_url')
          .list(path: 'User_Image');

      final List<String> filesToDelete = files
          .where((file) => file.name.startsWith(userId))
          .map((file) => 'User_Image/${file.name}')
          .toList();

      if (filesToDelete.isNotEmpty) {
        await supabase.storage.from('Avatar_url').remove(filesToDelete);
        print('Old avatar files deleted: $filesToDelete');
      }
    } catch (e) {
      print('No old files to delete or error: $e');
    }

    // 2. رفع الصورة الجديدة كالعادي
    await supabase.storage
        .from('Avatar_url')
        .upload(
          fileName,
          imageFile,
          fileOptions: const FileOptions(upsert: true),
        );

    // 3. جلب الرابط العام وتحديث الجدول
    final String publicUrl = supabase.storage
        .from('Avatar_url')
        .getPublicUrl(fileName);

    await supabase
        .from('profiles')
        .update({'avatar_url': publicUrl})
        .eq('id', userId);

    return publicUrl;
  }
}
