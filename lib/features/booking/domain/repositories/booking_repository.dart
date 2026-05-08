import 'package:labcorp_appointment/core/error/failure.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';
import 'package:labcorp_appointment/features/booking/domain/entities/booking.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';

abstract interface class BookingRepository {
  Future<({Booking? data, Failure? failure})> createBooking({
    required Lab lab,
    required Slot slot,
  });
}
