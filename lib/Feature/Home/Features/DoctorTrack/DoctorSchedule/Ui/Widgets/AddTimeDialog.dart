import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/DoctorScheduleModel.dart';

class AddTimeDialog extends StatefulWidget {
  final DoctorScheduleModel? existingSchedule;
  final String defaultDay;
  final Function(DoctorScheduleModel) onSave;

  const AddTimeDialog({
    super.key,
    this.existingSchedule,
    required this.defaultDay,
    required this.onSave,
  });

  @override
  State<AddTimeDialog> createState() => _AddTimeDialogState();
}

class _AddTimeDialogState extends State<AddTimeDialog> {
  late String _selectedDay;
  late TextEditingController _startTimeController;
  late TextEditingController _endTimeController;
  late TextEditingController _durationController;
  bool _isAvailable = true;

  final _formKey = GlobalKey<FormState>();

  static const List<String> days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  void initState() {
    super.initState();
    _selectedDay = widget.existingSchedule?.dayOfWeek ?? widget.defaultDay;
    _startTimeController = TextEditingController(
      text: widget.existingSchedule?.startTime ?? '09:00',
    );
    _endTimeController = TextEditingController(
      text: widget.existingSchedule?.endTime ?? '17:00',
    );
    _durationController = TextEditingController(
      text: widget.existingSchedule?.slotDuration.toString() ?? '30',
    );
    _isAvailable = widget.existingSchedule?.isAvailable ?? true;
  }

  @override
  void dispose() {
    _startTimeController.dispose();
    _endTimeController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  Future<void> _selectTime(TextEditingController controller) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked != null) {
      final hourStr = picked.hour.toString().padLeft(2, '0');
      final minuteStr = picked.minute.toString().padLeft(2, '0');
      controller.text = '$hourStr:$minuteStr';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingSchedule != null;

    return Container(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 20.h,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                isEditing ? 'Edit Working Hours' : 'Add Working Hours',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0F172A),
                ),
              ),
              SizedBox(height: 16.h),

              // Day Selection
              DropdownButtonFormField<String>(
                value: _selectedDay,
                items: days
                    .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedDay = val);
                },
                decoration: InputDecoration(
                  labelText: 'Working Day',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  prefixIcon: const Icon(Icons.calendar_today_rounded),
                ),
              ),
              SizedBox(height: 14.h),

              // Start Time
              TextFormField(
                controller: _startTimeController,
                readOnly: true,
                onTap: () => _selectTime(_startTimeController),
                decoration: InputDecoration(
                  labelText: 'Start Time',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  prefixIcon: const Icon(Icons.access_time_rounded),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 14.h),

              // End Time
              TextFormField(
                controller: _endTimeController,
                readOnly: true,
                onTap: () => _selectTime(_endTimeController),
                decoration: InputDecoration(
                  labelText: 'End Time',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  prefixIcon: const Icon(Icons.access_time_filled_rounded),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 14.h),

              // Slot Duration
              TextFormField(
                controller: _durationController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Slot Duration (minutes)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  prefixIcon: const Icon(Icons.timer_rounded),
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Required';
                  if (int.tryParse(val) == null) return 'Enter a valid number';
                  return null;
                },
              ),
              SizedBox(height: 12.h),

              // Availability Switch
              SwitchListTile(
                value: _isAvailable,
                onChanged: (val) => setState(() => _isAvailable = val),
                title: Text(
                  'Available for Appointments',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                activeColor: const Color(0xFF1A56DB),
              ),
              SizedBox(height: 20.h),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final model = DoctorScheduleModel(
                        id: widget.existingSchedule?.id ?? '',
                        doctorId: widget.existingSchedule?.doctorId ?? '',
                        dayOfWeek: _selectedDay,
                        startTime: _startTimeController.text,
                        endTime: _endTimeController.text,
                        slotDuration:
                            int.parse(_durationController.text.trim()),
                        isAvailable: _isAvailable,
                      );
                      widget.onSave(model);
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A56DB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    isEditing ? 'Save Changes' : 'Add Schedule',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
