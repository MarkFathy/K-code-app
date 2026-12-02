import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/core/network/api_endpoints.dart';
import 'package:k_code/src/core/network/network_request.dart';
import 'package:k_code/src/core/network/network_service.dart';
import 'package:k_code/src/core/shared/response_model.dart';
import 'package:k_code/src/core/shared/shared/data/models/profile_model.dart';
import 'package:k_code/src/core/shared/shared/data/models/settings_model.dart';

class SharedDataSource {
  Future<ResponseModel<SettingsModel>> getSettings() async {
    final NetworkRequest networkRequest = NetworkRequest(
      path: ApiEndpoints.settings,
      method: RequestMethod.get,
    );
    final value = await ConstantManager.serviceLocator
        .get<NetworkService>()
        .callApi(networkRequest);
    return ResponseModel.fromJson(
      value,
      (json) => SettingsModel.fromJson(json),
    );
  }

  Future<ResponseModel<ProfileModel>> getProfile() async {
    final NetworkRequest networkRequest = NetworkRequest(
      path: ApiEndpoints.profile,
      method: RequestMethod.get,
    );
    final value = await ConstantManager.serviceLocator
        .get<NetworkService>()
        .callApi(networkRequest);
    return ResponseModel.fromJson(value, (json) => ProfileModel.fromJson(json));
  }
}
