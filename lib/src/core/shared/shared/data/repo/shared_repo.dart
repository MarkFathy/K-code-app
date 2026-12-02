import 'package:multiple_result/multiple_result.dart';
import 'package:k_code/src/core/error/exceptions.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:k_code/src/core/shared/response_model.dart';
import 'package:k_code/src/core/shared/shared/data/data_source/shared_data_source.dart';
import 'package:k_code/src/core/shared/shared/data/models/profile_model.dart';
import 'package:k_code/src/core/shared/shared/data/models/settings_model.dart';

class SharedRepo {
  final SharedDataSource _sharedDataSource;

  SharedRepo(this._sharedDataSource);

  Future<Result<ResponseModel<SettingsModel>, Failure>> getSettings() async {
    try {
      final res = await _sharedDataSource.getSettings();
      return Success(res);
    } on ServerException catch (e) {
      return Error(Failure(e));
    }
  }

  Future<Result<ResponseModel<ProfileModel>, Failure>> getProfile() async {
    try {
      final res = await _sharedDataSource.getProfile();
      return Success(res);
    } on ServerException catch (e) {
      return Error(Failure(e));
    }
  }
}
