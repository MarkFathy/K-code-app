import 'package:equatable/equatable.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';

class ProductBenefitItem extends Equatable {
  final String title;
  final String text;

  const ProductBenefitItem({required this.title, required this.text});

  @override
  List<Object?> get props => [title, text];
}

class ProductTrustBadge extends Equatable {
  final String id;
  final String title;
  final String icon;
  final String text;

  const ProductTrustBadge({
    required this.id,
    required this.title,
    required this.icon,
    required this.text,
  });

  @override
  List<Object?> get props => [id, title, icon, text];
}

class ProductFaqItem extends Equatable {
  final String id;
  final String question;
  final String answer;

  const ProductFaqItem({
    required this.id,
    required this.question,
    required this.answer,
  });

  @override
  List<Object?> get props => [id, question, answer];
}

class ComplementaryRoutineItem extends Equatable {
  final int id;
  final String brand;
  final String name;
  final String size;
  final String category;
  final String reason;
  final bool optional;
  final double price;
  final String imageUrl;

  const ComplementaryRoutineItem({
    required this.id,
    required this.brand,
    required this.name,
    required this.size,
    required this.category,
    required this.reason,
    required this.optional,
    required this.price,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [
        id,
        brand,
        name,
        size,
        category,
        reason,
        optional,
        price,
        imageUrl,
      ];
}

class ProductReviewItem extends Equatable {
  final String userName;
  final double rating;
  final String comment;
  final String date;

  const ProductReviewItem({
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
  });

  @override
  List<Object?> get props => [userName, rating, comment, date];
}

class ProductDetailsEntity extends Equatable {
  final int id;
  final String name;
  final String brandName;
  final String brandImageUrl;
  final int? categoryId;
  final String categoryName;
  final String subCategoryName;
  final double price;
  final double? oldPrice;
  final String? discountTag;
  final int stock;
  final int salesCount;
  final double rating;
  final int reviewsCount;
  final bool isFavorite;
  final List<String> images;
  final String shortDescription;
  final String description;
  final String whyKcode;
  final String sku;
  final String barcode;
  final String size;
  final String texture;
  final String fragrance;
  final String countryOfOrigin;
  final bool sensitiveEligible;
  final String sensitiveStatus;
  final String sensitiveGuidance;
  final String limitationsNotes;
  final String howToUse;
  final String ingredients;
  final String timing;
  final String actives;
  final String role;
  final List<String> skinTypes;
  final List<String> concerns;
  final List<ProductBenefitItem> keyBenefits;
  final List<ProductTrustBadge> trustBadges;
  final List<ProductFaqItem> faqs;
  final List<ComplementaryRoutineItem> complementaryRoutine;
  final List<ProductReviewItem> reviews;

  const ProductDetailsEntity({
    required this.id,
    required this.name,
    required this.brandName,
    this.brandImageUrl = '',
    this.categoryId,
    this.categoryName = '',
    this.subCategoryName = '',
    required this.price,
    this.oldPrice,
    this.discountTag,
    this.stock = 0,
    this.salesCount = 0,
    this.rating = 0,
    this.reviewsCount = 0,
    this.isFavorite = false,
    this.images = const [],
    this.shortDescription = '',
    this.description = '',
    this.whyKcode = '',
    this.sku = '',
    this.barcode = '',
    this.size = '',
    this.texture = '',
    this.fragrance = '',
    this.countryOfOrigin = '',
    this.sensitiveEligible = false,
    this.sensitiveStatus = '',
    this.sensitiveGuidance = '',
    this.limitationsNotes = '',
    this.howToUse = '',
    this.ingredients = '',
    this.timing = '',
    this.actives = '',
    this.role = '',
    this.skinTypes = const [],
    this.concerns = const [],
    this.keyBenefits = const [],
    this.trustBadges = const [],
    this.faqs = const [],
    this.complementaryRoutine = const [],
    this.reviews = const [],
  });

  ProductEntity toProductEntity() => ProductEntity(
        id: id,
        name: name,
        brand: brandName,
        price: price,
        oldPrice: oldPrice,
        rating: rating,
        reviewsCount: reviewsCount,
        imageUrl: images.isNotEmpty ? images.first : '',
        isFavorite: isFavorite,
        discountTag: discountTag,
      );

  @override
  List<Object?> get props => [
        id,
        name,
        brandName,
        categoryId,
        price,
        stock,
        isFavorite,
        images,
      ];
}
