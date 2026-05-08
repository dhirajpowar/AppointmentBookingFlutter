import 'package:equatable/equatable.dart';
import 'package:labcorp_appointment/features/booking/domain/entities/booking.dart';

sealed class BookingState extends Equatable {
  const BookingState();
  @override
  List<Object?> get props => [];
}

final class BookingInitial extends BookingState {
  const BookingInitial();
}

final class BookingLoading extends BookingState {
  const BookingLoading();
}

final class BookingSuccess extends BookingState {
  final Booking booking;
  const BookingSuccess(this.booking);
  @override
  List<Object?> get props => [booking];
}

final class BookingError extends BookingState {
  final String message;
  const BookingError(this.message);
  @override
  List<Object?> get props => [message];
}
