import 'package:k_code/features/home/data/models/product_model.dart';
import 'package:k_code/features/products/data/models/product_details_model.dart';
import 'package:k_code/features/products/domain/entities/paginated_products_entity.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';
import 'package:k_code/src/core/network/api_endpoints.dart';
import 'package:k_code/src/core/network/network_request.dart';
import 'package:k_code/src/core/network/network_service.dart';
import 'package:k_code/src/core/shared/response_model.dart';

abstract class ProductsRemoteDataSource {
  Future<ResponseModel<PaginatedProductsEntity>> getProducts(
    ProductFilterEntity filter, {
    int page = 1,
  });

  Future<ResponseModel<ProductDetailsModel?>> getProductDetails(int productId);
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final NetworkService networkService;

  const ProductsRemoteDataSourceImpl(this.networkService);

  @override
  Future<ResponseModel<PaginatedProductsEntity>> getProducts(
    ProductFilterEntity filter, {
    int page = 1,
  }) async {
    final request = NetworkRequest(
      path: ApiEndpoints.filterProducts,
      method: RequestMethod.get,
      queryParameters: _buildQueryParams(filter, page: page),
    );

    final response = await networkService.callApi(request);
    final pagination = response['pagination'];
    final currentPage = _toInt(
      pagination is Map ? pagination['current_page'] : null,
      fallback: page,
    );
    final lastPage = _toInt(
      pagination is Map ? pagination['last_page'] : null,
      fallback: currentPage,
    );

    return ResponseModel.fromJson(
      response,
      (data) => PaginatedProductsEntity(
        products: _extractList(data)
            .map((e) => ProductModel.fromJson(e))
            .toList(),
        currentPage: currentPage,
        lastPage: lastPage,
      ),
    );
  }

  @override
  Future<ResponseModel<ProductDetailsModel?>> getProductDetails(
    int productId,
  ) async {
    final request = NetworkRequest(
      path: '${ApiEndpoints.products}/$productId',
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => data is Map<String, dynamic>
          ? ProductDetailsModel.fromJson(data)
          : null,
    );
  }

  Map<String, dynamic> _buildQueryParams(
    ProductFilterEntity filter, {
    required int page,
  }) {
    final params = <String, dynamic>{
      'page': page,
    };
    if (filter.searchQuery.trim().isNotEmpty) {
      params['search'] = filter.searchQuery.trim();
    }
    if (filter.minPrice != null) {
      params['min_price'] = filter.minPrice;
    }
    if (filter.maxPrice != null) {
      params['max_price'] = filter.maxPrice;
    }
    if (filter.minRating > 0) {
      params['min_rating'] = filter.minRating;
    }
    if (filter.brandId != null) {
      params['brand_id'] = filter.brandId;
    }
    if (filter.categoryId != null) {
      params['category_id'] = filter.categoryId;
    }
    if (filter.skinTypeId != null) {
      params['skin_type_id'] = filter.skinTypeId;
    }
    if (filter.sensitiveOnly) {
      params['sensitive_eligible'] = 1;
    }
    final sortParam = switch (filter.sort) {
      ProductSort.newest => 'latest',
      ProductSort.topRated => 'best_sellers',
      ProductSort.priceLow || ProductSort.priceHigh => null,
    };
    if (sortParam != null) {
      params['sort'] = sortParam;
    }
    return params;
  }

  int _toInt(dynamic value, {required int fallback}) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }

  List<Map<String, dynamic>> _extractList(dynamic data) {
    dynamic source = data;
    if (data is Map) {
      if (data['products'] is List) {
        source = data['products'];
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
