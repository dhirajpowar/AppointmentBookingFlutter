import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:labcorp_appointment/features/appointments/presentation/cubit/slots_cubit.dart';
import 'package:labcorp_appointment/features/appointments/presentation/cubit/slots_state.dart';
import 'package:labcorp_appointment/features/appointments/presentation/widgets/slot_tile.dart';
import 'package:labcorp_appointment/features/location/presentation/cubit/location_cubit.dart';
import 'package:labcorp_appointment/features/location/presentation/cubit/location_state.dart';
import 'package:labcorp_appointment/shared/theme/app_theme.dart';
import 'package:labcorp_appointment/shared/widgets/empty_state_widget.dart';
import 'package:labcorp_appointment/shared/widgets/error_widget.dart';
import 'package:labcorp_appointment/shared/widgets/loading_widget.dart';

class DateTimeScreen extends StatelessWidget {
  const DateTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locationState = context.read<LocationCubit>().state;
    final selectedLab = locationState is LocationLoaded ? locationState.selectedLab : null;
    return _DateTimeView(labId: selectedLab?.id ?? '');
  }
}

class _DateTimeView extends StatefulWidget {
  final String labId;
  const _DateTimeView({required this.labId});

  @override
  State<_DateTimeView> createState() => _DateTimeViewState();
}

class _DateTimeViewState extends State<_DateTimeView> {
  DateTime _selectedDate = DateTime.now();
  final DateTime _firstDate = DateTime.now();
  final DateTime _lastDate = DateTime.now().add(const Duration(days: 13));

  @override
  void initState() {
    super.initState();
    if (widget.labId.isNotEmpty) {
      context.read<SlotsCubit>().loadSlots(labId: widget.labId, date: _selectedDate);
    }
  }

  void _onDateChanged(DateTime date) {
    setState(() => _selectedDate = date);
    context.read<SlotsCubit>().loadSlots(labId: widget.labId, date: date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Date & Time')),
      body: Column(
        children: [
          _DatePicker(
            selectedDate: _selectedDate,
            firstDate: _firstDate,
            lastDate: _lastDate,
            onDateChanged: _onDateChanged,
          ),
          const Divider(height: 1),
          Expanded(
            child: BlocBuilder<SlotsCubit, SlotsState>(
              builder: (context, state) => switch (state) {
                SlotsInitial() || SlotsLoading() => const LoadingWidget(),
                SlotsError(:final message) => AppErrorWidget(
                    message: message,
                    onRetry: () => context
                        .read<SlotsCubit>()
                        .loadSlots(labId: widget.labId, date: _selectedDate),
                  ),
                SlotsEmpty() => const EmptyStateWidget(
                    message: 'No appointments available for this date.\nPlease choose another day.',
                  ),
                SlotsLoaded(:final slots, :final selectedSlot) => GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 2.2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: slots.length,
                    itemBuilder: (context, index) {
                      final slot = slots[index];
                      return SlotTile(
                        slot: slot,
                        isSelected: selectedSlot?.id == slot.id,
                        onTap: () => context.read<SlotsCubit>().selectSlot(slot),
                      );
                    },
                  ),
              },
            ),
          ),
          BlocBuilder<SlotsCubit, SlotsState>(
            builder: (context, state) {
              final isReady = state is SlotsLoaded && state.selectedSlot != null;
              return _ContinueButton(isEnabled: isReady);
            },
          ),
        ],
      ),
    );
  }
}

class _DatePicker extends StatelessWidget {
  final DateTime selectedDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime> onDateChanged;

  const _DatePicker({
    required this.selectedDate,
    required this.firstDate,
    required this.lastDate,
    required this.onDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        itemCount: 14,
        itemBuilder: (context, index) {
          final date = firstDate.add(Duration(days: index));
          final isSelected = DateUtils.isSameDay(date, selectedDate);
          return GestureDetector(
            onTap: () => onDateChanged(date),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 52,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.divider,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('MMM').format(date).toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      color: isSelected ? Colors.white70 : AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    date.day.toString(),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    DateFormat('E').format(date),
                    style: TextStyle(
                      fontSize: 10,
                      color: isSelected ? Colors.white70 : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ContinueButton extends StatelessWidget {
  final bool isEnabled;
  const _ContinueButton({required this.isEnabled});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: ElevatedButton(
        onPressed: isEnabled ? () => context.push('/review') : null,
        child: const Text('Continue'),
      ),
    );
  }
}
