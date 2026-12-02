import 'package:k_code/features/home/domain/entities/preset_routine_entity.dart';
import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetMenPresetRoutinesUseCase {
  final HomeRepository _repository;

  const GetMenPresetRoutinesUseCase(this._repository);

  Future<Result<List<PresetRoutineEntity>, Failure>> call() {
    return _repository.getMenPresetRoutines();
  }
}
