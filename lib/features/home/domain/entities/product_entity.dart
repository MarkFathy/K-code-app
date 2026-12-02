import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int id;
  final String name;
  final String brand;
  final double price;
  final double? oldPrice;
  final double rating;
  final int reviewsCount;
  final String imageUrl;
  final bool isFavorite;
  final String? discountTag;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    this.oldPrice,
    required this.rating,
    required this.reviewsCount,
    required this.imageUrl,
    this.isFavorite = false,
    this.discountTag,
  });

  ProductEntity copyWith({
    int? id,
    String? name,
    String? brand,
    double? price,
    double? oldPrice,
    double? rating,
    int? reviewsCount,
    String? imageUrl,
    bool? isFavorite,
    String? discountTag,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      price: price ?? this.price,
      oldPrice: oldPrice ?? this.oldPrice,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
      discountTag: discountTag ?? this.discountTag,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        brand,
        price,
        oldPrice,
        rating,
        reviewsCount,
        imageUrl,
        isFavorite,
        discountTag,
      ];
}
