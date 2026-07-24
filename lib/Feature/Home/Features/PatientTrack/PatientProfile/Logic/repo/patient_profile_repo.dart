abstract class PatientProfileRepo {
  Future<Map<String, dynamic>> getPatientProfile();
  Future<void> signOut();
}
