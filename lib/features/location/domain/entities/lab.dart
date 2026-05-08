import 'package:equatable/equatable.dart';

class Lab extends Equatable {
  final String id;
  final String name;
  final String address;
  final double distanceMiles;
  final bool hasWeekendSlots;

  const Lab({
    required this.id,
    required this.name,
    required this.address,
    required this.distanceMiles,
    this.hasWeekendSlots = false,
  });

  @override
  List<Object> get props => [id, name, address, distanceMiles, hasWeekendSlots];
}
