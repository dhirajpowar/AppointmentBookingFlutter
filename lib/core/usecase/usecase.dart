import 'package:labcorp_appointment/core/error/failure.dart';

abstract interface class UseCase<T, Params> {
  Future<({T? data, Failure? failure})> call(Params params);
}

final class NoParams {
  const NoParams();
}
