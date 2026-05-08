import 'package:equatable/equatable.dart';

class Slot extends Equatable {
  final String id;
  final String labId;
  final DateTime dateTime;
  final bool isAvailable;

  const Slot({
    required this.id,
    required this.labId,
    required this.dateTime,
    required this.isAvailable,
  });

  String get displayTime {
    final h = dateTime.hour;
    final m = dateTime.minute.toString().padLeft(2, '0');
    final period = h >= 12 ? 'PM' : 'AM';
    final hour = h > 12 ? h - 12 : (h == 0 ? 12 : h);
    return '$hour:$m $period';
  }

  @override
  List<Object> get props => [id, labId, dateTime, isAvailable];
}
