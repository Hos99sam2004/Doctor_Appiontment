abstract class RescheduleRepo {
  Future<List<String>> getAvailableSlots(String doctorId, String date);
  Future<void> rescheduleAppointment({
    required String appointmentId,
    required String newDate,
    required String newTime,
  });
}
