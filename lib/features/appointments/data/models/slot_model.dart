import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';

class SlotModel extends Slot {
  const SlotModel({
    required super.id,
    required super.labId,
    required super.dateTime,
    required super.isAvailable,
  });
}
