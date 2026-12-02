import 'package:equatable/equatable.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';

class PresetRoutineStepEntity extends Equatable {
  final int order;
  final String stepName;
  final String useTime;
  final String reason;
  final String frequency;
  final String application;
  final ProductEntity? product;

  const PresetRoutineStepEntity({
    required this.order,
    required this.stepName,
    this.useTime = '',
    this.reason = '',
    this.frequency = '',
    this.application = '',
    this.product,
  });

  @override
  List<Object?> get props => [
        order,
        stepName,
        useTime,
        reason,
        frequency,
        application,
        product,
      ];
}

class PresetRoutineEntity extends Equatable {
  final int id;
  final String slug;
  final String title;
  final String subtitle;
  final String description;
  final String skinType;
  final String audience;
  final String cardNote;
  final String amTiming;
  final String pmTiming;
  final String imageUrl;
  final double totalPrice;
  final int productsCount;
  final List<String> benefits;
  final List<PresetRoutineStepEntity> steps;

  const PresetRoutineEntity({
    required this.id,
    required this.slug,
    required this.title,
    required this.subtitle,
    this.description = '',
    this.skinType = '',
    this.audience = '',
    this.cardNote = '',
    this.amTiming = '',
    this.pmTiming = '',
    this.imageUrl = '',
    this.totalPrice = 0,
    this.productsCount = 0,
    this.benefits = const [],
    this.steps = const [],
  });

  @override
  List<Object?> get props => [
        id,
        slug,
        title,
        subtitle,
        description,
        skinType,
        audience,
        cardNote,
        amTiming,
        pmTiming,
        imageUrl,
        totalPrice,
        productsCount,
        benefits,
        steps,
      ];
}
