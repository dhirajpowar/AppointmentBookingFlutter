import 'package:labcorp_appointment/core/error/failure.dart';
import 'package:labcorp_appointment/core/usecase/usecase.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';
import 'package:labcorp_appointment/features/location/domain/repositories/lab_repository.dart';

class GetNearbyLabs implements UseCase<List<Lab>, NoParams> {
  final LabRepository _repository;
  GetNearbyLabs(this._repository);

  @override
  Future<({List<Lab>? data, Failure? failure})> call(NoParams params) =>
      _repository.getNearbyLabs();
}
