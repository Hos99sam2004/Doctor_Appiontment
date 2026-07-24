abstract class RescheduleState {}

class RescheduleInitial extends RescheduleState {}

class RescheduleSlotsLoading extends RescheduleState {}

class RescheduleSlotsLoaded extends RescheduleState {
  final List<String> slots;
  RescheduleSlotsLoaded(this.slots);
}

class RescheduleSubmitting extends RescheduleState {}

class RescheduleSuccess extends RescheduleState {}

class RescheduleError extends RescheduleState {
  final String message;
  RescheduleError(this.message);
}
