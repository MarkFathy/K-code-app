import 'package:k_code/features/home/domain/entities/preset_routine_entity.dart';
import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetPresetRoutineDetailUseCase {
  final HomeRepository _repository;

  const GetPresetRoutineDetailUseCase(this._repository);

  Future<Result<PresetRoutineEntity, Failure>> call(String slug) {
    return _repository.getPresetRoutineDetail(slug);
  }
}
