class UploadedFilesModel {
  String? avatarUrl;
  String? medicalLicenseUrl;
  String? nationalIdUrl;
  String? certificateUrl;

  UploadedFilesModel.fromJson(Map<String, dynamic> json) {
    avatarUrl = json['avatar_url'];
    medicalLicenseUrl = json['medical_license_url'];
    nationalIdUrl = json['national_id_url'];
    certificateUrl = json['certificate_url'];
  }
  UploadedFilesModel({
    this.avatarUrl,
    this.medicalLicenseUrl,
    this.nationalIdUrl,
    this.certificateUrl,
  });
}
