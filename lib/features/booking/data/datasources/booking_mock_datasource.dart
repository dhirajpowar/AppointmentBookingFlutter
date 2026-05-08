import 'dart:math';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';
import 'package:labcorp_appointment/features/booking/data/models/booking_model.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';

abstract interface class BookingDataSource {
  Future<BookingModel> createBooking({required Lab lab, required Slot slot});
}

class BookingMockDataSource implements BookingDataSource {
  @override
  Future<BookingModel> createBooking({required Lab lab, required Slot slot}) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    final now = DateTime.now();
    final datePart =
        '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    final suffix = (1000 + Random().nextInt(9000)).toString();
    return BookingModel(
      reference: 'LCB-$datePart-$suffix',
      lab: lab,
      slot: slot,
      bookedAt: now,
    );
  }
}
