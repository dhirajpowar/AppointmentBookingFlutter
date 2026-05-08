import 'package:equatable/equatable.dart';
import 'package:labcorp_appointment/core/error/failure.dart';
import 'package:labcorp_appointment/core/usecase/usecase.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';
import 'package:labcorp_appointment/features/appointments/domain/repositories/slot_repository.dart';

class SlotParams extends Equatable {
  final String labId;
  final DateTime date;
  const SlotParams({required this.labId, required this.date});

  @override
  List<Object> get props => [labId, date];
}

class GetAvailableSlots implements UseCase<List<Slot>, SlotParams> {
  final SlotRepository _repository;
  GetAvailableSlots(this._repository);

  @override
  Future<({List<Slot>? data, Failure? failure})> call(SlotParams params) =>
      _repository.getAvailableSlots(labId: params.labId, date: params.date);
}
