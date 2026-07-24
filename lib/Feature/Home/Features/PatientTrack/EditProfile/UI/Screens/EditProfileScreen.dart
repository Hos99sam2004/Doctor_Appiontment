import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/Logic/cubit/edit_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/EditProfile/Logic/cubit/edit_profile_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    context.read<EditProfileCubit>().loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _selectedImage = File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20.sp, color: colorScheme.onSurface),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text('Edit Profile', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: colorScheme.onSurface)),
      ),
      body: BlocConsumer<EditProfileCubit, EditProfileState>(
        listener: (context, state) {
          if (state is EditProfileLoaded) {
            _nameController.text = state.profile['full_name'] ?? '';
            _phoneController.text = state.profile['phone'] ?? '';
          }
          if (state is EditProfileSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile updated successfully!'), backgroundColor: Colors.green),
            );
            Navigator.of(context).pop();
          }
          if (state is EditProfileError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: colorScheme.error),
            );
          }
        },
        builder: (context, state) {
          if (state is EditProfileLoading) {
            return Center(child: CircularProgressIndicator(color: colorScheme.primary));
          }

          final isUpdating = state is EditProfileUpdating;
          final avatarUrl = (state is EditProfileLoaded) ? state.profile['avatar_url'] : null;

          return SingleChildScrollView(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 54.r,
                        backgroundColor: colorScheme.primaryContainer,
                        backgroundImage: _selectedImage != null
                            ? FileImage(_selectedImage!) as ImageProvider
                            : (avatarUrl != null ? NetworkImage(avatarUrl) : null),
                        child: _selectedImage == null && avatarUrl == null
                            ? Icon(Icons.person, size: 54.sp, color: colorScheme.primary)
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            padding: EdgeInsets.all(10.w),
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(color: colorScheme.primary.withOpacity(0.3), blurRadius: 8)],
                            ),
                            child: Icon(Icons.camera_alt_rounded, size: 18.sp, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32.h),
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Icons.person_outline_rounded, color: colorScheme.primary),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.r)),
                  ),
                ),
                SizedBox(height: 16.h),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Phone Number',
                    prefixIcon: Icon(Icons.phone_outlined, color: colorScheme.primary),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.r)),
                  ),
                ),
                SizedBox(height: 40.h),
                FilledButton(
                  onPressed: isUpdating
                      ? null
                      : () {
                          context.read<EditProfileCubit>().saveProfile(
                                fullName: _nameController.text.trim(),
                                phone: _phoneController.text.trim(),
                                imageFile: _selectedImage,
                              );
                        },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 54.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  ),
                  child: isUpdating
                      ? SizedBox(width: 22.w, height: 22.h, child: CircularProgressIndicator(color: colorScheme.onPrimary, strokeWidth: 2))
                      : Text('Save Changes', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
