import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/cubit/doctor_profile_cubit.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/cubit/doctor_profile_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorProfileModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorProfile/Logic/models/DoctorClinicModel.dart';
import 'package:hossam_templete_for_apps/Feature/cubit/main_cubit.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';

class ProfileActions extends StatelessWidget {
  final DoctorProfileModel profile;
  final DoctorClinicModel? clinic;

  const ProfileActions({super.key, required this.profile, this.clinic});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _ActionTile(
            icon: Icons.edit_outlined,
            title: 'Edit Profile',
            color: const Color(0xFF1A56DB),
            onTap: () => _showEditProfileBottomSheet(context),
          ),
          _DividerLine(),
          _ActionTile(
            icon: Icons.local_hospital_outlined,
            title: 'Edit Clinic Info',
            color: const Color(0xFF0EA5E9),
            onTap: () => _showEditClinicBottomSheet(context),
          ),
          _DividerLine(),
          _ActionTile(
            icon: Icons.language_outlined,
            title: 'Change Language',
            color: const Color(0xFF8B5CF6),
            onTap: () => _showLanguageDialog(context),
          ),
          _DividerLine(),
          _ActionTile(
            icon: Icons.lock_outline_rounded,
            title: 'Change Password',
            color: const Color(0xFFF59E0B),
            onTap: () => _showChangePasswordSheet(context),
          ),
          _DividerLine(),
          _ActionTile(
            icon: Icons.logout_rounded,
            title: 'Sign Out',
            color: const Color(0xFFEF4444),
            onTap: () => _confirmSignOut(context),
          ),
        ],
      ),
    );
  }

  void _showEditProfileBottomSheet(BuildContext context) {
    final cubit = context.read<DoctorProfileCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: EditProfileBottomSheet(profile: profile, clinic: clinic),
      ),
    );
  }

  void _showEditClinicBottomSheet(BuildContext context) {
    final cubit = context.read<DoctorProfileCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: EditClinicBottomSheet(clinic: clinic),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Text(
          'Language',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LangOption(flag: 'US', label: 'English', langCode: 'en'),
            SizedBox(height: 8.h),
            _LangOption(flag: 'EG', label: 'العربية', langCode: 'ar'),
          ],
        ),
      ),
    );
  }

  void _showChangePasswordSheet(BuildContext context) {
    final cubit = context.read<DoctorProfileCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: const ChangePasswordBottomSheet(),
      ),
    );
  }

  Future<void> _confirmSignOut(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Text('Sign Out', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Sign Out',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await sl<SupabaseClient>().auth.signOut();
      if (context.mounted) context.go(Routes.login);
    }
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(icon, color: color, size: 20.r),
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        size: 14.r,
        color: Colors.grey,
      ),
      onTap: onTap,
    );
  }
}

class _DividerLine extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, color: Colors.grey.shade100, indent: 56.w);
  }
}

class _LangOption extends StatelessWidget {
  final String flag;
  final String label;
  final String langCode;

  const _LangOption({
    required this.flag,
    required this.label,
    required this.langCode,
  });

  @override
  Widget build(BuildContext context) {
    final mainCubit = sl<MainCubit>();
    final isCurrent = mainCubit.locale.languageCode == langCode;

    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: () {
        mainCubit.changeLanguage(langCode);
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isCurrent
              ? const Color(0xFF1A56DB).withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isCurrent ? const Color(0xFF1A56DB) : Colors.grey.shade200,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: TextStyle(fontSize: 24.sp)),
            SizedBox(width: 12.w),
            Text(
              label,
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            if (isCurrent)
              Icon(
                Icons.check_circle_rounded,
                color: const Color(0xFF1A56DB),
                size: 20.r,
              ),
          ],
        ),
      ),
    );
  }
}

// ── Edit Profile Bottom Sheet ──────────────────────────────────────────────────

class EditProfileBottomSheet extends StatefulWidget {
  final DoctorProfileModel profile;
  final DoctorClinicModel? clinic;

  const EditProfileBottomSheet({super.key, required this.profile, this.clinic});

  @override
  State<EditProfileBottomSheet> createState() => _EditProfileBottomSheetState();
}

class _EditProfileBottomSheetState extends State<EditProfileBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _licenseCtrl;
  late final TextEditingController _experienceCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _aboutCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.profile.fullName);
    _phoneCtrl = TextEditingController(text: widget.profile.phone ?? '');
    _licenseCtrl = TextEditingController(
      text: widget.profile.licenseNumber ?? '',
    );
    _experienceCtrl = TextEditingController(
      text: widget.profile.experienceYears?.toString() ?? '',
    );
    _priceCtrl = TextEditingController(
      text: widget.profile.consultationPrice?.toString() ?? '',
    );
    _aboutCtrl = TextEditingController(text: widget.profile.about ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _licenseCtrl.dispose();
    _experienceCtrl.dispose();
    _priceCtrl.dispose();
    _aboutCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Edit Profile',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20.h),
              _Field(
                ctrl: _nameCtrl,
                label: 'Full Name',
                icon: Icons.person_outline,
              ),
              SizedBox(height: 12.h),
              _Field(
                ctrl: _phoneCtrl,
                label: 'Phone',
                icon: Icons.phone_outlined,
                type: TextInputType.phone,
              ),
              SizedBox(height: 12.h),
              _Field(
                ctrl: _licenseCtrl,
                label: 'License Number',
                icon: Icons.badge_outlined,
              ),
              SizedBox(height: 12.h),
              _Field(
                ctrl: _experienceCtrl,
                label: 'Experience (years)',
                icon: Icons.work_history_outlined,
                type: TextInputType.number,
              ),
              SizedBox(height: 12.h),
              _Field(
                ctrl: _priceCtrl,
                label: 'Consultation Price (\$)',
                icon: Icons.attach_money,
                type: const TextInputType.numberWithOptions(decimal: true),
              ),
              SizedBox(height: 12.h),
              _Field(
                ctrl: _aboutCtrl,
                label: 'About',
                icon: Icons.info_outline,
                maxLines: 4,
              ),
              SizedBox(height: 24.h),
              BlocConsumer<DoctorProfileCubit, DoctorProfileState>(
                listener: (context, state) {
                  if (state is DoctorProfileUpdated) Navigator.pop(context);
                  if (state is DoctorProfileError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  final isLoading = state is DoctorProfileUpdating;
                  return SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A56DB),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                      onPressed: isLoading ? null : _submit,
                      child: isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            )
                          : Text(
                              'Save Changes',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  );
                },
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final updated = widget.profile.copyWith(
      fullName: _nameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      licenseNumber: _licenseCtrl.text.trim(),
      experienceYears: int.tryParse(_experienceCtrl.text.trim()),
      consultationPrice: double.tryParse(_priceCtrl.text.trim()),
      about: _aboutCtrl.text.trim(),
    );
    context.read<DoctorProfileCubit>().updateDoctorProfile(updated);
  }
}

// ── Edit Clinic Bottom Sheet ───────────────────────────────────────────────────

class EditClinicBottomSheet extends StatefulWidget {
  final DoctorClinicModel? clinic;

  const EditClinicBottomSheet({super.key, this.clinic});

  @override
  State<EditClinicBottomSheet> createState() => _EditClinicBottomSheetState();
}

class _EditClinicBottomSheetState extends State<EditClinicBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _phoneCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.clinic?.clinicName ?? '');
    _addressCtrl = TextEditingController(text: widget.clinic?.address ?? '');
    _cityCtrl = TextEditingController(text: widget.clinic?.city ?? '');
    _phoneCtrl = TextEditingController(text: widget.clinic?.clinicPhone ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Edit Clinic',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20.h),
              _Field(
                ctrl: _nameCtrl,
                label: 'Clinic Name',
                icon: Icons.business_outlined,
              ),
              SizedBox(height: 12.h),
              _Field(
                ctrl: _addressCtrl,
                label: 'Address',
                icon: Icons.location_on_outlined,
              ),
              SizedBox(height: 12.h),
              _Field(
                ctrl: _cityCtrl,
                label: 'City',
                icon: Icons.location_city_outlined,
              ),
              SizedBox(height: 12.h),
              _Field(
                ctrl: _phoneCtrl,
                label: 'Phone',
                icon: Icons.phone_outlined,
                type: TextInputType.phone,
              ),
              SizedBox(height: 24.h),
              BlocConsumer<DoctorProfileCubit, DoctorProfileState>(
                listener: (context, state) {
                  if (state is DoctorProfileUpdated) Navigator.pop(context);
                  if (state is DoctorProfileError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  final isLoading = state is DoctorProfileUpdating;
                  return SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0EA5E9),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                      onPressed: isLoading ? null : _submit,
                      child: isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            )
                          : Text(
                              'Save Clinic',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  );
                },
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final model = DoctorClinicModel(
      clinicId: widget.clinic?.clinicId ?? '',
      clinicName: _nameCtrl.text.trim(),
      address: _addressCtrl.text.trim(),
      city: _cityCtrl.text.trim(),
      clinicPhone: _phoneCtrl.text.trim(),
    );
    context.read<DoctorProfileCubit>().updateClinicInfo(model);
  }
}

// ── Change Password Bottom Sheet ───────────────────────────────────────────────

class ChangePasswordBottomSheet extends StatefulWidget {
  const ChangePasswordBottomSheet({super.key});

  @override
  State<ChangePasswordBottomSheet> createState() =>
      _ChangePasswordBottomSheetState();
}

class _ChangePasswordBottomSheetState extends State<ChangePasswordBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Change Password',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20.h),
              _PasswordField(
                ctrl: _currentCtrl,
                label: 'Current Password',
                obscure: _obscureCurrent,
                onToggle: () =>
                    setState(() => _obscureCurrent = !_obscureCurrent),
              ),
              SizedBox(height: 12.h),
              _PasswordField(
                ctrl: _newCtrl,
                label: 'New Password',
                obscure: _obscureNew,
                onToggle: () => setState(() => _obscureNew = !_obscureNew),
                validator: (v) =>
                    (v == null || v.length < 8) ? 'Min 8 characters' : null,
              ),
              SizedBox(height: 12.h),
              _PasswordField(
                ctrl: _confirmCtrl,
                label: 'Confirm Password',
                obscure: _obscureConfirm,
                onToggle: () =>
                    setState(() => _obscureConfirm = !_obscureConfirm),
                validator: (v) =>
                    v != _newCtrl.text ? 'Passwords do not match' : null,
              ),
              SizedBox(height: 24.h),
              BlocConsumer<DoctorProfileCubit, DoctorProfileState>(
                listener: (context, state) {
                  if (state is DoctorProfileUpdated) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Password changed successfully!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                  if (state is DoctorProfileError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  final isLoading = state is DoctorProfileUpdating;
                  return SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF59E0B),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                      onPressed: isLoading ? null : _submit,
                      child: isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            )
                          : Text(
                              'Change Password',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  );
                },
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<DoctorProfileCubit>().changePassword(
      _currentCtrl.text.trim(),
      _newCtrl.text.trim(),
    );
  }
}

// ── Shared Form Widgets ────────────────────────────────────────────────────────

class _Field extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final IconData icon;
  final TextInputType type;
  final int maxLines;

  const _Field({
    required this.ctrl,
    required this.label,
    required this.icon,
    this.type = TextInputType.text,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: ctrl,
      keyboardType: type,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20.r),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final bool obscure;
  final VoidCallback onToggle;
  final String? Function(String?)? validator;

  const _PasswordField({
    required this.ctrl,
    required this.label,
    required this.obscure,
    required this.onToggle,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: ctrl,
      obscureText: obscure,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(Icons.lock_outline, size: 20.r),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            size: 20.r,
          ),
          onPressed: onToggle,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      ),
    );
  }
}
