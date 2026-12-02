import 'package:k_code/features/products/domain/entities/product_details_entity.dart';

class ProductDetailsModel extends ProductDetailsEntity {
  const ProductDetailsModel({
    required super.id,
    required super.name,
    required super.brandName,
    super.brandImageUrl,
    super.categoryId,
    super.categoryName,
    super.subCategoryName,
    required super.price,
    super.oldPrice,
    super.discountTag,
    super.stock,
    super.salesCount,
    super.rating,
    super.reviewsCount,
    super.isFavorite,
    super.images,
    super.shortDescription,
    super.description,
    super.whyKcode,
    super.sku,
    super.barcode,
    super.size,
    super.texture,
    super.fragrance,
    super.countryOfOrigin,
    super.sensitiveEligible,
    super.sensitiveStatus,
    super.sensitiveGuidance,
    super.limitationsNotes,
    super.howToUse,
    super.ingredients,
    super.timing,
    super.actives,
    super.role,
    super.skinTypes,
    super.concerns,
    super.keyBenefits,
    super.trustBadges,
    super.faqs,
    super.complementaryRoutine,
    super.reviews,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    final brandMap = json['brand'] is Map ? json['brand'] as Map : const {};
    final categoryMap =
        json['category'] is Map ? json['category'] as Map : const {};
    final subCategoryMap =
        json['sub_category'] is Map ? json['sub_category'] as Map : const {};
    final quickView =
        json['quick_view'] is Map ? json['quick_view'] as Map : const {};
    final specs = json['specifications'] is Map
        ? json['specifications'] as Map
        : const {};

    final rawImages = <String>[];
    final mainImage = (json['image'] ?? '').toString();
    if (mainImage.isNotEmpty) rawImages.add(mainImage);
    for (final key in const ['images', 'product_images']) {
      final list = json[key];
      if (list is List) {
        for (final item in list) {
          final url = item is Map
              ? (item['image'] ?? item['url'] ?? '').toString()
              : item.toString();
          if (url.isNotEmpty && !rawImages.contains(url)) {
            rawImages.add(url);
          }
        }
      }
    }

    final rawOffers = json['offers'];
    double? oldPrice;
    String? discountTag;
    final price = _toDouble(json['price']);
    if (rawOffers is List && rawOffers.isNotEmpty && rawOffers.first is Map) {
      final offer = rawOffers.first as Map;
      final offerPrice = _toDouble(offer['new_price'] ?? offer['price']);
      if (offerPrice > 0 && offerPrice < price) {
        oldPrice = price;
      }
      final pct = _toInt(offer['discount_percentage'] ?? offer['discount']);
      if (pct > 0) discountTag = '-$pct%';
    }

    final rawBenefits =
        json['key_benefits'] ?? json['formula_insights'] ?? const [];
    final benefits = rawBenefits is List
        ? rawBenefits
            .whereType<Map>()
            .map(
              (b) => ProductBenefitItem(
                title: (b['title'] ?? '').toString(),
                text: (b['text'] ?? '').toString(),
              ),
            )
            .where((b) => b.title.isNotEmpty || b.text.isNotEmpty)
            .toList()
        : const <ProductBenefitItem>[];

    final rawBadges = json['trust_badges'];
    final badges = rawBadges is List
        ? rawBadges
            .whereType<Map>()
            .map(
              (b) => ProductTrustBadge(
                id: (b['id'] ?? '').toString(),
                title: (b['title'] ?? '').toString(),
                icon: (b['icon'] ?? '').toString(),
                text: (b['text'] ?? '').toString(),
              ),
            )
            .toList()
        : const <ProductTrustBadge>[];

    final rawFaqs = json['product_faqs'];
    final faqs = rawFaqs is List
        ? rawFaqs
            .whereType<Map>()
            .map(
              (f) => ProductFaqItem(
                id: (f['id'] ?? '').toString(),
                question: (f['question'] ?? '').toString(),
                answer: (f['answer'] ?? '').toString(),
              ),
            )
            .where((f) => f.question.isNotEmpty)
            .toList()
        : const <ProductFaqItem>[];

    final rawComp = json['complementary_routine'];
    final compRoutine = rawComp is List
        ? rawComp
            .whereType<Map>()
            .map(
              (c) => ComplementaryRoutineItem(
                id: _toInt(c['id']),
                brand: (c['brand'] ?? '').toString(),
                name: (c['name'] ?? '').toString(),
                size: (c['size'] ?? '').toString(),
                category: (c['category'] ?? '').toString(),
                reason: (c['reason'] ?? '').toString(),
                optional: c['optional'] == true,
                price: _toDouble(c['price']),
                imageUrl: (c['image'] ?? '').toString(),
              ),
            )
            .toList()
        : const <ComplementaryRoutineItem>[];

    final rawReviews = json['reviews'];
    final reviews = rawReviews is List
        ? rawReviews
            .whereType<Map>()
            .map(
              (r) => ProductReviewItem(
                userName:
                    (r['user_name'] ?? r['user']?['name'] ?? 'Customer')
                        .toString(),
                rating: _toDouble(r['rating']),
                comment: (r['comment'] ?? r['review'] ?? '').toString(),
                date: (r['created_at'] ?? '').toString(),
              ),
            )
            .toList()
        : const <ProductReviewItem>[];

    final skinTypesList = _extractNames(json['skin_types']);
    final concernsList = _extractNames(json['concerns']);

    return ProductDetailsModel(
      id: _toInt(json['id']),
      name: (json['name'] ?? json['short_name'] ?? '').toString(),
      brandName: (brandMap['name'] ?? specs['brand'] ?? '').toString(),
      brandImageUrl: (brandMap['image'] ?? '').toString(),
      categoryId:
          categoryMap['id'] != null ? _toInt(categoryMap['id']) : null,
      categoryName: (categoryMap['name'] ?? '').toString(),
      subCategoryName: (subCategoryMap['name'] ?? '').toString(),
      price: price,
      oldPrice: oldPrice,
      discountTag: discountTag,
      stock: _toInt(json['stock']),
      salesCount: _toInt(json['sales_count']),
      rating: _toDouble(json['review_rating'] ?? json['rating']),
      reviewsCount: _toInt(json['num_reviews']),
      isFavorite: json['is_favorite'] == true,
      images: rawImages,
      shortDescription: (json['short_description'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      whyKcode: (json['why_kcode'] ?? '').toString(),
      sku: (json['sku'] ?? '').toString(),
      barcode: (json['barcode'] ?? specs['barcode'] ?? '').toString(),
      size: (json['size'] ?? specs['size'] ?? '').toString(),
      texture: (json['texture'] ??
              quickView['texture'] ??
              specs['texture'] ??
              '')
          .toString(),
      fragrance: (json['fragrance'] ??
              quickView['fragrance'] ??
              specs['fragrance'] ??
              '')
          .toString(),
      countryOfOrigin: (json['country_of_origin'] ?? '').toString(),
      sensitiveEligible: json['sensitive_eligible'] == true,
      sensitiveStatus: (json['sensitive_status'] ??
              quickView['sensitive_status'] ??
              '')
          .toString(),
      sensitiveGuidance: (json['sensitive_guidance'] ?? '').toString(),
      limitationsNotes: (json['limitations_notes'] ?? '').toString(),
      howToUse: (json['how_to_use'] ?? '').toString(),
      ingredients:
          (json['ingredients'] ?? specs['ingredients'] ?? '').toString(),
      timing: (quickView['timing'] ?? json['usage_frequency'] ?? '').toString(),
      actives: (quickView['actives'] ?? '').toString(),
      role: (json['role'] ?? quickView['role'] ?? specs['type'] ?? '')
          .toString(),
      skinTypes: skinTypesList,
      concerns: concernsList,
      keyBenefits: benefits,
      trustBadges: badges,
      faqs: faqs,
      complementaryRoutine: compRoutine,
      reviews: reviews,
    );
  }

  static List<String> _extractNames(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .map((e) => e is Map ? (e['name'] ?? '').toString() : e.toString())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  static int _toInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}
