import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:labcorp_appointment/features/location/presentation/cubit/location_cubit.dart';
import 'package:labcorp_appointment/features/location/presentation/cubit/location_state.dart';
import 'package:labcorp_appointment/features/location/presentation/widgets/location_card.dart';
import 'package:labcorp_appointment/shared/theme/app_theme.dart';
import 'package:labcorp_appointment/shared/widgets/error_widget.dart';
import 'package:labcorp_appointment/shared/widgets/loading_widget.dart';

class LocationListScreen extends StatefulWidget {
  const LocationListScreen({super.key});

  @override
  State<LocationListScreen> createState() => _LocationListScreenState();
}

class _LocationListScreenState extends State<LocationListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<LocationCubit>().loadLabs();
  }

  @override
  Widget build(BuildContext context) => const _LocationListView();
}

class _LocationListView extends StatelessWidget {
  const _LocationListView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select a Location')),
      body: BlocBuilder<LocationCubit, LocationState>(
        builder: (context, state) => switch (state) {
          LocationInitial() || LocationLoading() => const LoadingWidget(),
          LocationError(:final message) => AppErrorWidget(
              message: message,
              onRetry: () => context.read<LocationCubit>().loadLabs(),
            ),
          LocationLoaded(:final labs, :final selectedLab) => Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    itemCount: labs.length,
                    itemBuilder: (context, index) {
                      final lab = labs[index];
                      return LocationCard(
                        lab: lab,
                        isSelected: selectedLab?.id == lab.id,
                        onTap: () => context.read<LocationCubit>().selectLab(lab),
                      );
                    },
                  ),
                ),
                _ContinueButton(isEnabled: selectedLab != null),
              ],
            ),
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
        onPressed: isEnabled ? () => context.push('/appointments') : null,
        child: const Text('Continue'),
      ),
    );
  }
}
