import 'package:labcorp_appointment/features/location/domain/entities/lab.dart';

class LabModel extends Lab {
  const LabModel({
    required super.id,
    required super.name,
    required super.address,
    required super.distanceMiles,
    super.hasWeekendSlots = false,
  });

  factory LabModel.fromJson(Map<String, dynamic> json) => LabModel(
        id: json['id'] as String,
        name: json['name'] as String,
        address: json['address'] as String,
        distanceMiles: (json['distanceMiles'] as num).toDouble(),
        hasWeekendSlots: json['hasWeekendSlots'] as bool? ?? false,
      );
}
