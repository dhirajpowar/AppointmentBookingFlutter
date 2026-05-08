import 'package:get_it/get_it.dart';
import 'package:labcorp_appointment/features/appointments/data/datasources/slot_mock_datasource.dart';
import 'package:labcorp_appointment/features/appointments/data/repositories/slot_repository_impl.dart';
import 'package:labcorp_appointment/features/appointments/domain/repositories/slot_repository.dart';
import 'package:labcorp_appointment/features/appointments/domain/usecases/get_available_slots.dart';
import 'package:labcorp_appointment/features/appointments/presentation/cubit/slots_cubit.dart';
import 'package:labcorp_appointment/features/booking/data/datasources/booking_mock_datasource.dart';
import 'package:labcorp_appointment/features/booking/data/repositories/booking_repository_impl.dart';
import 'package:labcorp_appointment/features/booking/domain/repositories/booking_repository.dart';
import 'package:labcorp_appointment/features/booking/domain/usecases/create_booking.dart';
import 'package:labcorp_appointment/features/booking/presentation/cubit/booking_cubit.dart';
import 'package:labcorp_appointment/features/location/data/datasources/lab_mock_datasource.dart';
import 'package:labcorp_appointment/features/location/data/repositories/lab_repository_impl.dart';
import 'package:labcorp_appointment/features/location/domain/repositories/lab_repository.dart';
import 'package:labcorp_appointment/features/location/domain/usecases/get_nearby_labs.dart';
import 'package:labcorp_appointment/features/location/presentation/cubit/location_cubit.dart';

final sl = GetIt.instance;

void setupDependencies() {
  // ── Location ──────────────────────────────────────────────────────────────
  sl.registerLazySingleton<LabDataSource>(() => LabMockDataSource());
  sl.registerLazySingleton<LabRepository>(() => LabRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetNearbyLabs(sl()));
  sl.registerFactory(() => LocationCubit(sl()));

  // ── Appointments ──────────────────────────────────────────────────────────
  sl.registerLazySingleton<SlotDataSource>(() => SlotMockDataSource());
  sl.registerLazySingleton<SlotRepository>(() => SlotRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetAvailableSlots(sl()));
  sl.registerFactory(() => SlotsCubit(sl()));

  // ── Booking ───────────────────────────────────────────────────────────────
  sl.registerLazySingleton<BookingDataSource>(() => BookingMockDataSource());
  sl.registerLazySingleton<BookingRepository>(() => BookingRepositoryImpl(sl()));
  sl.registerLazySingleton(() => CreateBooking(sl()));
  sl.registerFactory(() => BookingCubit(sl()));
}
