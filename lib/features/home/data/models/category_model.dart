import 'package:flutter/material.dart';
import 'package:k_code/features/home/domain/entities/category_entity.dart';

class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.title,
    required super.icon,
    super.imageUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json, {int index = 0}) {
    final rawImage = json['image'] ?? json['image_url'];
    return CategoryModel(
      id: _toInt(json['id']),
      title: (json['name'] ?? json['title'] ?? json['translation'])?.toString() ?? '',
      icon: _iconForIndex(index),
      imageUrl: rawImage?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      if (imageUrl != null) 'image': imageUrl,
    };
  }

  static IconData _iconForIndex(int index) {
    const icons = <IconData>[
      Icons.water_drop_outlined,
      Icons.opacity_outlined,
      Icons.science_outlined,
      Icons.spa_outlined,
      Icons.wb_sunny_outlined,
      Icons.face_retouching_natural_outlined,
      Icons.visibility_outlined,
      Icons.auto_awesome_outlined,
    ];
    if (index < 0 || index >= icons.length) {
      return Icons.category_outlined;
    }
    return icons[index];
  }

  static int _toInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}