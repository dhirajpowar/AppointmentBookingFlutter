import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labcorp_appointment/core/usecase/usecase.dart';
import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';
import 'package:labcorp_appointment/features/location/domain/usecases/get_nearby_labs.dart';
import 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  final GetNearbyLabs _getNearbyLabs;

  LocationCubit(this._getNearbyLabs) : super(const LocationInitial());

  Future<void> loadLabs() async {
    emit(const LocationLoading());
    final result = await _getNearbyLabs(const NoParams());
    if (result.failure != null) {
      emit(LocationError(result.failure!.message));
    } else {
      emit(LocationLoaded(labs: result.data!));
    }
  }

  void selectLab(Lab lab) {
    final current = state;
    if (current is LocationLoaded) {
      emit(current.copyWith(selectedLab: lab));
    }
  }
}
