import 'package:k_code/features/home/domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.brand,
    required super.price,
    super.oldPrice,
    required super.rating,
    required super.reviewsCount,
    required super.imageUrl,
    super.isFavorite,
    super.discountTag,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: _toInt(json['id']),
      name: (json['name'] ?? json['title'] ?? json['product_name'])
              ?.toString() ??
          '',
      brand: _parseBrand(json['brand']),
      price: _toDouble(json['price'] ?? json['sale_price']),
      oldPrice: _toNullableDouble(
          json['old_price'] ?? json['oldPrice'] ?? json['compare_price']),
      rating: _toDouble(json['rating'] ?? json['average_rating']),
      reviewsCount:
          _toInt(json['reviews_count'] ?? json['reviewsCount'] ?? json['ratings_count']),
      imageUrl: _parseImage(json['image'] ??
          json['image_url'] ??
          json['thumbnail'] ??
          json['imageUrl']),
      isFavorite: json['is_favorite'] == true || json['isFavorite'] == true,
      discountTag: (json['discount'] ?? json['discount_tag'] ?? json['discountTag'])
          ?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'price': price,
      if (oldPrice != null) 'old_price': oldPrice,
      'rating': rating,
      'reviews_count': reviewsCount,
      'image_url': imageUrl,
      'is_favorite': isFavorite,
      if (discountTag != null) 'discount_tag': discountTag,
    };
  }

  static String _parseBrand(dynamic brand) {
    if (brand is Map) {
      return (brand['name'] ?? brand['title'] ?? brand['brand_name'])
              ?.toString() ??
          '';
    }
    return brand?.toString() ?? '';
  }

  static String _parseImage(dynamic image) {
    if (image is Map) {
      return (image['url'] ?? image['src'] ?? image['path'] ?? image['image'])
              ?.toString() ??
          '';
    }
    return image?.toString() ?? '';
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }

  static double? _toNullableDouble(dynamic value) {
    if (value == null || value.toString().isEmpty) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }

  static int _toInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}