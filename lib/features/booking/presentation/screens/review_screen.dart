import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:labcorp_appointment/features/appointments/presentation/cubit/slots_cubit.dart';
import 'package:labcorp_appointment/features/appointments/presentation/cubit/slots_state.dart';
import 'package:labcorp_appointment/features/booking/presentation/cubit/booking_cubit.dart';
import 'package:labcorp_appointment/features/booking/presentation/cubit/booking_state.dart';
import 'package:labcorp_appointment/features/location/presentation/cubit/location_cubit.dart';
import 'package:labcorp_appointment/features/location/presentation/cubit/location_state.dart';
import 'package:labcorp_appointment/shared/theme/app_theme.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) => const _ReviewView();
}

class _ReviewView extends StatelessWidget {
  const _ReviewView();

  @override
  Widget build(BuildContext context) {
    final locationState = context.read<LocationCubit>().state;
    final slotsState = context.read<SlotsCubit>().state;

    final lab = locationState is LocationLoaded ? locationState.selectedLab : null;
    final slot = slotsState is SlotsLoaded ? slotsState.selectedSlot : null;

    return BlocListener<BookingCubit, BookingState>(
      listener: (context, state) {
        if (state is BookingSuccess) {
          context.pushReplacement('/confirmation');
        } else if (state is BookingError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<BookingCubit>().reset();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Review & Confirm')),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Booking Summary',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _SummaryCard(
                      icon: Icons.science_outlined,
                      title: 'Location',
                      value: lab?.name ?? '—',
                      subtitle: lab?.address,
                    ),
                    const SizedBox(height: 12),
                    _SummaryCard(
                      icon: Icons.calendar_today_outlined,
                      title: 'Date',
                      value: slot != null
                          ? DateFormat('EEEE, MMMM d, y').format(slot.dateTime)
                          : '—',
                    ),
                    const SizedBox(height: 12),
                    _SummaryCard(
                      icon: Icons.access_time_outlined,
                      title: 'Time',
                      value: slot?.displayTime ?? '—',
                    ),
                  ],
                ),
              ),
            ),
            BlocBuilder<BookingCubit, BookingState>(
              builder: (context, state) {
                final isLoading = state is BookingLoading;
                return Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(top: BorderSide(color: AppColors.divider)),
                  ),
                  child: ElevatedButton(
                    onPressed: isLoading || lab == null || slot == null
                        ? null
                        : () => context
                            .read<BookingCubit>()
                            .submit(lab: lab, slot: slot),
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text('Confirm Booking'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String? subtitle;

  const _SummaryCard({
    required this.icon,
    required this.title,
    required this.value,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
