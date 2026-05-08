import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';
import 'package:labcorp_appointment/features/appointments/domain/usecases/get_available_slots.dart';
import 'slots_state.dart';

class SlotsCubit extends Cubit<SlotsState> {
  final GetAvailableSlots _getAvailableSlots;

  SlotsCubit(this._getAvailableSlots) : super(const SlotsInitial());

  Future<void> loadSlots({required String labId, required DateTime date}) async {
    emit(const SlotsLoading());
    final result = await _getAvailableSlots(SlotParams(labId: labId, date: date));
    if (result.failure != null) {
      emit(SlotsError(result.failure!.message));
    } else if (result.data!.isEmpty) {
      emit(SlotsEmpty(selectedDate: date));
    } else {
      emit(SlotsLoaded(slots: result.data!, selectedDate: date));
    }
  }

  void selectSlot(Slot slot) {
    final current = state;
    if (current is SlotsLoaded) {
      emit(current.copyWith(selectedSlot: slot));
    }
  }
}
