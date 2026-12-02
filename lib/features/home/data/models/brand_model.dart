import 'package:k_code/features/home/domain/entities/brand_entity.dart';

class BrandModel extends BrandEntity {
  const BrandModel({
    required super.id,
    required super.name,
    super.origin,
    super.imageUrl,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    final rawImage = json['image'] ?? json['logo'] ?? json['image_url'];
    return BrandModel(
      id: _toInt(json['id']),
      name: (json['name'] ?? json['title'] ?? json['brand_name'])?.toString() ?? '',
      origin: (json['origin'] ?? json['country'] ?? 'Korea')?.toString() ?? 'Korea',
      imageUrl: rawImage?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'origin': origin,
      if (imageUrl != null) 'image': imageUrl,
    };
  }

  static int _toInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}