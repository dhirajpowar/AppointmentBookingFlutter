import 'package:labcorp_appointment/core/error/failure.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';

abstract interface class SlotRepository {
  Future<({List<Slot>? data, Failure? failure})> getAvailableSlots({
    required String labId,
    required DateTime date,
  });
}
