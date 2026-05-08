import 'package:equatable/equatable.dart';
import 'package:labcorp_appointment/core/error/failure.dart';
import 'package:labcorp_appointment/core/usecase/usecase.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';
import 'package:labcorp_appointment/features/booking/domain/entities/booking.dart';
import 'package:labcorp_appointment/features/booking/domain/repositories/booking_repository.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';

class BookingParams extends Equatable {
  final Lab lab;
  final Slot slot;
  const BookingParams({required this.lab, required this.slot});

  @override
  List<Object> get props => [lab, slot];
}

class CreateBooking implements UseCase<Booking, BookingParams> {
  final BookingRepository _repository;
  CreateBooking(this._repository);

  @override
  Future<({Booking? data, Failure? failure})> call(BookingParams params) =>
      _repository.createBooking(lab: params.lab, slot: params.slot);
}
