import 'package:k_code/features/home/data/models/brand_model.dart';
import 'package:k_code/features/home/data/models/category_model.dart';
import 'package:k_code/features/home/data/models/faq_model.dart';
import 'package:k_code/features/home/data/models/preset_routine_model.dart';
import 'package:k_code/features/home/data/models/product_model.dart';
import 'package:k_code/src/core/network/api_endpoints.dart';
import 'package:k_code/src/core/network/network_request.dart';
import 'package:k_code/src/core/network/network_service.dart';
import 'package:k_code/src/core/shared/response_model.dart';

abstract class HomeRemoteDataSource {
  Future<ResponseModel<List<ProductModel>>> getBestSellers();

  Future<ResponseModel<List<ProductModel>>> getSpecialOffers();

  Future<ResponseModel<List<CategoryModel>>> getCategories();

  Future<ResponseModel<List<BrandModel>>> getTopBrands();

  Future<ResponseModel<List<FaqModel>>> getFaqs();

  Future<ResponseModel<String>> getAnnouncement();

  Future<ResponseModel<dynamic>> subscribeNewsletter(String email);

  Future<ResponseModel<List<PresetRoutineModel>>> getPresetRoutines();

  Future<ResponseModel<List<PresetRoutineModel>>> getMenPresetRoutines();

  Future<ResponseModel<PresetRoutineModel?>> getPresetRoutineDetail(String slug);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final NetworkService networkService;

  const HomeRemoteDataSourceImpl(this.networkService);

  @override
  Future<ResponseModel<List<ProductModel>>> getBestSellers() async {
    final request = NetworkRequest(
      path: ApiEndpoints.bestSellers,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => _extractList(data, 'products')
          .map((e) => ProductModel.fromJson(e))
          .toList(),
    );
  }

  @override
  Future<ResponseModel<List<ProductModel>>> getSpecialOffers() async {
    final request = NetworkRequest(
      path: ApiEndpoints.offers,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => _extractList(data, 'offers')
          .map((e) => ProductModel.fromJson(e))
          .toList(),
    );
  }

  @override
  Future<ResponseModel<List<CategoryModel>>> getCategories() async {
    final request = NetworkRequest(
      path: ApiEndpoints.categories,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) {
        final list = _extractList(data, 'categories');
        return list
            .asMap()
            .entries
            .map((e) => CategoryModel.fromJson(e.value, index: e.key))
            .toList();
      },
    );
  }

  @override
  Future<ResponseModel<List<BrandModel>>> getTopBrands() async {
    final request = NetworkRequest(
      path: ApiEndpoints.brands,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => _extractList(data, 'brands')
          .map((e) => BrandModel.fromJson(e))
          .toList(),
    );
  }

  @override
  Future<ResponseModel<List<FaqModel>>> getFaqs() async {
    final request = NetworkRequest(
      path: ApiEndpoints.faqs,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => _extractList(data, 'faqs')
          .map((e) => FaqModel.fromJson(e))
          .toList(),
    );
  }

  @override
  Future<ResponseModel<List<PresetRoutineModel>>> getPresetRoutines() async {
    final request = NetworkRequest(
      path: ApiEndpoints.presetRoutines,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => _extractList(data, 'routines')
          .map((e) => PresetRoutineModel.fromJson(e))
          .toList(),
    );
  }

  @override
  Future<ResponseModel<List<PresetRoutineModel>>> getMenPresetRoutines() async {
    final request = NetworkRequest(
      path: ApiEndpoints.menPresetRoutines,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => _extractList(data, 'routines')
          .map((e) => PresetRoutineModel.fromJson(e))
          .toList(),
    );
  }

  @override
  Future<ResponseModel<PresetRoutineModel?>> getPresetRoutineDetail(
    String slug,
  ) async {
    final request = NetworkRequest(
      path: '${ApiEndpoints.presetRoutines}/$slug',
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => data is Map<String, dynamic>
          ? PresetRoutineModel.fromJson(data)
          : null,
    );
  }

  @override
  Future<ResponseModel<String>> getAnnouncement() async {
    final request = NetworkRequest(
      path: ApiEndpoints.announcementBanner,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) {
        if (data is Map) {
          return (data['message'] ??
                  data['text'] ??
                  data['content'] ??
                  data['title'] ??
                  data['announcement'])
              ?.toString() ??
          '';
        }
        return data?.toString() ?? '';
      },
    );
  }

  @override
  Future<ResponseModel<dynamic>> subscribeNewsletter(String email) async {
    final request = NetworkRequest(
      path: ApiEndpoints.newsletterSubscribe,
      method: RequestMethod.post,
      body: {'email': email.trim()},
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(response, (data) => data);
  }

  List<Map<String, dynamic>> _extractList(dynamic data, String key) {
    dynamic source = data;
    if (data is Map) {
      if (data[key] is List) {
        source = data[key];
      } else {
        for (final candidate in const ['data', 'items', 'results']) {
          if (data[candidate] is List) {
            source = data[candidate];
            break;
          }
        }
      }
    }

    if (source is List) {
      return source
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }
    return const [];
  }
}