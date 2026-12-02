import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

class OnboardingItemEntity extends Equatable {
  final String title;
  final String description;
  final IconData icon;

  const OnboardingItemEntity({
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  List<Object?> get props => [title, description, icon];
}
