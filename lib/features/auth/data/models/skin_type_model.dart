import 'package:k_code/features/auth/domain/entities/skin_type_entity.dart';

class SkinTypeModel extends SkinTypeEntity {
  const SkinTypeModel({
    required super.id,
    required super.name,
    super.description,
    super.image,
  });

  factory SkinTypeModel.fromJson(Map<String, dynamic> json) {
    return SkinTypeModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      image: (json['image'] ?? json['image_url'])?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (description != null) 'description': description,
      if (image != null) 'image': image,
    };
  }
}
