import 'package:equatable/equatable.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';

sealed class LocationState extends Equatable {
  const LocationState();
  @override
  List<Object?> get props => [];
}

final class LocationInitial extends LocationState {
  const LocationInitial();
}

final class LocationLoading extends LocationState {
  const LocationLoading();
}

final class LocationLoaded extends LocationState {
  final List<Lab> labs;
  final Lab? selectedLab;
  const LocationLoaded({required this.labs, this.selectedLab});

  LocationLoaded copyWith({Lab? selectedLab}) =>
      LocationLoaded(labs: labs, selectedLab: selectedLab ?? this.selectedLab);

  @override
  List<Object?> get props => [labs, selectedLab];
}

final class LocationError extends LocationState {
  final String message;
  const LocationError(this.message);
  @override
  List<Object?> get props => [message];
}
