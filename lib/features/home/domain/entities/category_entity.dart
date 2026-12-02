import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CategoryEntity extends Equatable {
  final int id;
  final String title;
  final IconData icon;
  final String? imageUrl;

  const CategoryEntity({
    required this.id,
    required this.title,
    required this.icon,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, title, icon, imageUrl];
}
