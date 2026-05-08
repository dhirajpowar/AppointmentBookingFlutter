import 'package:labcorp_appointment/core/error/failure.dart';
import 'package:labcorp_appointment/features/location/data/datasources/lab_mock_datasource.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';
import 'package:labcorp_appointment/features/location/domain/repositories/lab_repository.dart';

class LabRepositoryImpl implements LabRepository {
  final LabDataSource _dataSource;
  LabRepositoryImpl(this._dataSource);

  @override
  Future<({List<Lab>? data, Failure? failure})> getNearbyLabs() async {
    try {
      final labs = await _dataSource.getNearbyLabs();
      return (data: labs, failure: null);
    } catch (e) {
      return (data: null, failure: ServerFailure('Failed to load locations. Please try again.'));
    }
  }
}
