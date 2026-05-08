import 'package:equatable/equatable.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';

sealed class SlotsState extends Equatable {
  const SlotsState();
  @override
  List<Object?> get props => [];
}

final class SlotsInitial extends SlotsState {
  const SlotsInitial();
}

final class SlotsLoading extends SlotsState {
  const SlotsLoading();
}

final class SlotsLoaded extends SlotsState {
  final List<Slot> slots;
  final Slot? selectedSlot;
  final DateTime selectedDate;

  const SlotsLoaded({
    required this.slots,
    required this.selectedDate,
    this.selectedSlot,
  });

  SlotsLoaded copyWith({Slot? selectedSlot, DateTime? selectedDate}) => SlotsLoaded(
        slots: slots,
        selectedDate: selectedDate ?? this.selectedDate,
        selectedSlot: selectedSlot ?? this.selectedSlot,
      );

  @override
  List<Object?> get props => [slots, selectedSlot, selectedDate];
}

final class SlotsEmpty extends SlotsState {
  final DateTime selectedDate;
  const SlotsEmpty({required this.selectedDate});
  @override
  List<Object?> get props => [selectedDate];
}

final class SlotsError extends SlotsState {
  final String message;
  const SlotsError(this.message);
  @override
  List<Object?> get props => [message];
}
