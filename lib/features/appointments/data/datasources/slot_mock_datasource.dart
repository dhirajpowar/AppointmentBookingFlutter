import 'package:labcorp_appointment/features/appointments/data/models/slot_model.dart';

abstract interface class SlotDataSource {
  Future<List<SlotModel>> getAvailableSlots({
    required String labId,
    required DateTime date,
  });
}

class SlotMockDataSource implements SlotDataSource {
  // Slot times offered each day (08:00 – 16:30 in 30-min intervals)
  static const _allHours = [8, 9, 10, 11, 12, 13, 14, 15, 16];
  static const _allMinutes = [0, 30];

  @override
  Future<List<SlotModel>> getAvailableSlots({
    required String labId,
    required DateTime date,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    // Use date.day to vary availability realistically across dates.
    // Days divisible by 7 → no slots (fully booked).
    // Days divisible by 3 → only morning slots.
    // Otherwise → full day slots.
    if (date.day % 7 == 0) return [];

    final slots = <SlotModel>[];
    int index = 0;

    for (final hour in _allHours) {
      for (final minute in _allMinutes) {
        if (hour == 16 && minute == 30) continue; // last slot is 16:00

        // Morning only on days divisible by 3
        if (date.day % 3 == 0 && hour >= 13) continue;

        final dt = DateTime(date.year, date.month, date.day, hour, minute);
        slots.add(SlotModel(
          id: '${labId}_${date.toIso8601String().substring(0, 10)}_$index',
          labId: labId,
          dateTime: dt,
          isAvailable: true,
        ));
        index++;
      }
    }

    return slots;
  }
}
