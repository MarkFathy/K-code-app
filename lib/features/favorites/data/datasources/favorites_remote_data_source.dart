import 'package:k_code/features/home/data/models/product_model.dart';
import 'package:k_code/src/core/network/api_endpoints.dart';
import 'package:k_code/src/core/network/network_request.dart';
import 'package:k_code/src/core/network/network_service.dart';
import 'package:k_code/src/core/shared/response_model.dart';

abstract class FavoritesRemoteDataSource {
  Future<ResponseModel<List<ProductModel>>> getFavorites();

  Future<ResponseModel<dynamic>> addFavorite(int productId);

  Future<ResponseModel<dynamic>> removeFavorite(int productId);
}

class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  final NetworkService networkService;

  const FavoritesRemoteDataSourceImpl(this.networkService);

  @override
  Future<ResponseModel<List<ProductModel>>> getFavorites() async {
    final request = NetworkRequest(
      path: ApiEndpoints.favorites,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => _extractList(data)
          .map((e) => ProductModel.fromJson(_resolveProduct(e)))
          .toList(),
    );
  }

  @override
  Future<ResponseModel<dynamic>> addFavorite(int productId) async {
    final request = NetworkRequest(
      path: ApiEndpoints.favoriteItem(productId),
      method: RequestMethod.post,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(response, (data) => data);
  }

  @override
  Future<ResponseModel<dynamic>> removeFavorite(int productId) async {
    final request = NetworkRequest(
      path: ApiEndpoints.favoriteItem(productId),
      method: RequestMethod.delete,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(response, (data) => data);
  }

  Map<String, dynamic> _resolveProduct(Map<String, dynamic> item) {
    final nested = item['product'];
    if (nested is Map) {
      return Map<String, dynamic>.from(nested);
    }
    return item;
  }

  List<Map<String, dynamic>> _extractList(dynamic data) {
    dynamic source = data;
    if (data is Map) {
      if (data['favorites'] is List) {
        source = data['favorites'];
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