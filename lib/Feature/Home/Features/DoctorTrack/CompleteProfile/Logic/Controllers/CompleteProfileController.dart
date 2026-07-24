import 'package:flutter/material.dart';

class CompleteprofileController {
  final fullName = TextEditingController();

  final doctorPhone = TextEditingController();

  final experienceYears = TextEditingController();

  final licenseNumber = TextEditingController();

  final consultationPrice = TextEditingController();

  final about = TextEditingController();

  final clinicName = TextEditingController();

  final clinicPhone = TextEditingController();

  final clinicAddress = TextEditingController();

  final clinicCity = TextEditingController();

  void dispose() {
    fullName.dispose();

    doctorPhone.dispose();

    about.dispose();

    clinicName.dispose();

    experienceYears.dispose();

    licenseNumber.dispose();

    consultationPrice.dispose();

    clinicAddress.dispose();

    clinicCity.dispose();

    clinicPhone.dispose();
  }
}
