import 'package:labcorp_appointment/features/location/data/models/lab_model.dart';

abstract interface class LabDataSource {
  Future<List<LabModel>> getNearbyLabs();
}

class LabMockDataSource implements LabDataSource {
  @override
  Future<List<LabModel>> getNearbyLabs() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const [
      LabModel(
        id: 'lab_001',
        name: 'LabCorp — Midtown',
        address: '530 E 70th St, New York, NY 10021',
        distanceMiles: 0.8,
        hasWeekendSlots: true,
      ),
      LabModel(
        id: 'lab_002',
        name: 'LabCorp — Downtown',
        address: '317 E 34th St, New York, NY 10016',
        distanceMiles: 1.4,
        hasWeekendSlots: false,
      ),
      LabModel(
        id: 'lab_003',
        name: 'LabCorp — Upper West Side',
        address: '2880 Broadway, New York, NY 10025',
        distanceMiles: 2.1,
        hasWeekendSlots: true,
      ),
      LabModel(
        id: 'lab_004',
        name: 'LabCorp — Chelsea',
        address: '275 8th Ave, New York, NY 10011',
        distanceMiles: 3.0,
        hasWeekendSlots: false,
      ),
      LabModel(
        id: 'lab_005',
        name: 'LabCorp — Gramercy',
        address: '10 Union Square E, New York, NY 10003',
        distanceMiles: 3.7,
        hasWeekendSlots: true,
      ),
      LabModel(
        id: 'lab_006',
        name: 'LabCorp — Financial District',
        address: '55 Water St, New York, NY 10041',
        distanceMiles: 5.2,
        hasWeekendSlots: false,
      ),
    ];
  }
}
