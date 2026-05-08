import 'package:labcorp_appointment/core/error/failure.dart';
import 'package:labcorp_appointment/features/appointments/data/datasources/slot_mock_datasource.dart';
import 'package:labcorp_appointment/features/appointments/domain/entities/slot.dart';
import 'package:labcorp_appointment/features/appointments/domain/repositories/slot_repository.dart';

class SlotRepositoryImpl implements SlotRepository {
  final SlotDataSource _dataSource;
  SlotRepositoryImpl(this._dataSource);

  @override
  Future<({List<Slot>? data, Failure? failure})> getAvailableSlots({
    required String labId,
    required DateTime date,
  }) async {
    try {
      final slots = await _dataSource.getAvailableSlots(labId: labId, date: date);
      return (data: slots, failure: null);
    } catch (e) {
      return (data: null, failure: ServerFailure('Failed to load slots. Please try again.'));
    }
  }
}
