import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:labcorp_appointment/core/di/injection.dart';
import 'package:labcorp_appointment/features/appointments/presentation/cubit/slots_cubit.dart';
import 'package:labcorp_appointment/features/appointments/presentation/screens/date_time_screen.dart';
import 'package:labcorp_appointment/features/booking/presentation/cubit/booking_cubit.dart';
import 'package:labcorp_appointment/features/booking/presentation/screens/confirmation_screen.dart';
import 'package:labcorp_appointment/features/booking/presentation/screens/review_screen.dart';
import 'package:labcorp_appointment/features/location/presentation/cubit/location_cubit.dart';
import 'package:labcorp_appointment/features/location/presentation/screens/location_list_screen.dart';
import 'package:labcorp_appointment/shared/theme/app_theme.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const LocationListScreen()),
    GoRoute(path: '/appointments', builder: (context, state) => const DateTimeScreen()),
    GoRoute(path: '/review', builder: (context, state) => const ReviewScreen()),
    GoRoute(path: '/confirmation', builder: (context, state) => const ConfirmationScreen()),
  ],
);

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // Location and Slots cubits are provided at the app level so selections
    // persist across screen transitions within the booking flow.
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<LocationCubit>()),
        BlocProvider(create: (_) => sl<SlotsCubit>()),
        BlocProvider(create: (_) => sl<BookingCubit>()),
      ],
      child: MaterialApp.router(
        title: 'LabCorp Appointments',
        theme: AppTheme.light,
        routerConfig: _router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
