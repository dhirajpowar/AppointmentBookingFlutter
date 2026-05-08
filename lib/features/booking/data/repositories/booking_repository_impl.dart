import 'package:labcorp_appointment/core/error/failure.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';
import 'package:labcorp_appointment/features/booking/data/datasources/booking_mock_datasource.dart';
import 'package:labcorp_appointment/features/booking/domain/entities/booking.dart';
import 'package:labcorp_appointment/features/booking/domain/repositories/booking_repository.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingDataSource _dataSource;
  BookingRepositoryImpl(this._dataSource);

  @override
  Future<({Booking? data, Failure? failure})> createBooking({
    required Lab lab,
    required Slot slot,
  }) async {
    try {
      final booking = await _dataSource.createBooking(lab: lab, slot: slot);
      return (data: booking, failure: null);
    } catch (e) {
      return (data: null, failure: ServerFailure('Booking failed. Please try again.'));
    }
  }
}
