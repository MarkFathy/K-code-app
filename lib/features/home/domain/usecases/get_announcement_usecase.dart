import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetAnnouncementUseCase {
  final HomeRepository _repository;

  const GetAnnouncementUseCase(this._repository);

  Future<Result<String, Failure>> call() {
    return _repository.getAnnouncement();
  }
}