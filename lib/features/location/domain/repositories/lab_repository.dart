import 'package:labcorp_appointment/core/error/failure.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';

abstract interface class LabRepository {
  Future<({List<Lab>? data, Failure? failure})> getNearbyLabs();
}
