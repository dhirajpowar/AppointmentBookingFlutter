import 'package:equatable/equatable.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';

class Booking extends Equatable {
  final String reference;
  final Lab lab;
  final Slot slot;
  final DateTime bookedAt;

  const Booking({
    required this.reference,
    required this.lab,
    required this.slot,
    required this.bookedAt,
  });

  @override
  List<Object> get props => [reference, lab, slot, bookedAt];
}
