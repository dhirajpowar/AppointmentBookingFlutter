import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';
import 'package:labcorp_appointment/features/booking/domain/usecases/create_booking.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';
import 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final CreateBooking _createBooking;

  BookingCubit(this._createBooking) : super(const BookingInitial());

  Future<void> submit({required Lab lab, required Slot slot}) async {
    emit(const BookingLoading());
    final result = await _createBooking(BookingParams(lab: lab, slot: slot));
    if (result.failure != null) {
      emit(BookingError(result.failure!.message));
    } else {
      emit(BookingSuccess(result.data!));
    }
  }

  void reset() => emit(const BookingInitial());
}
