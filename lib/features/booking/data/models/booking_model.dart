import 'package:labcorp_appointment/features/booking/domain/entities/booking.dart';

class BookingModel extends Booking {
  const BookingModel({
    required super.reference,
    required super.lab,
    required super.slot,
    required super.bookedAt,
  });
}
