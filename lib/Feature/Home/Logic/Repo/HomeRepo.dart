import 'dart:io';

abstract class Homerepo {
  Future<Map<String, dynamic>> getProfile(dynamic context);
  // Future< Map<String, dynamic> > getDoctors(dynamic context);
  
  Future<String> AddPhoto({required File imageFile, required String userId});

}
