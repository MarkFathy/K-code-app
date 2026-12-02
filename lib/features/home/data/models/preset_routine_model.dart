import 'package:k_code/features/home/data/models/product_model.dart';
import 'package:k_code/features/home/domain/entities/preset_routine_entity.dart';

class PresetRoutineStepModel extends PresetRoutineStepEntity {
  const PresetRoutineStepModel({
    required super.order,
    required super.stepName,
    super.useTime,
    super.reason,
    super.frequency,
    super.application,
    super.product,
  });

  factory PresetRoutineStepModel.fromJson(Map<String, dynamic> json) {
    final rawProduct = json['product'];
    return PresetRoutineStepModel(
      order: _toInt(json['display_order'] ?? json['step_number']),
      stepName: (json['step_name'] ?? json['role'] ?? '').toString(),
      useTime: (json['use_time'] ?? json['use_time_ar'] ?? '').toString(),
      reason: (json['reason'] ?? '').toString(),
      frequency: (json['frequency'] ?? '').toString(),
      application: (json['application'] ?? '').toString(),
      product: rawProduct is Map<String, dynamic>
          ? ProductModel.fromJson(rawProduct)
          : null,
    );
  }

  static int _toInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}

class PresetRoutineModel extends PresetRoutineEntity {
  const PresetRoutineModel({
    required super.id,
    required super.slug,
    required super.title,
    required super.subtitle,
    super.description,
    super.skinType,
    super.audience,
    super.cardNote,
    super.amTiming,
    super.pmTiming,
    super.imageUrl,
    super.totalPrice,
    super.productsCount,
    super.benefits,
    super.steps,
  });

  factory PresetRoutineModel.fromJson(Map<String, dynamic> json) {
    final timing = json['timing'] is Map ? json['timing'] as Map : const {};
    final cover = json['cover'] is Map ? json['cover'] as Map : const {};
    final rawBenefits = json['benefits'];
    final rawSteps = json['steps'];

    return PresetRoutineModel(
      id: _toInt(json['id'] ?? json['routine_id']),
      slug: (json['slug'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      skinType: (json['skin_type'] ?? '').toString(),
      audience: (json['audience'] ?? '').toString(),
      cardNote: (json['card_note'] ?? '').toString(),
      amTiming: (timing['am'] ?? '').toString(),
      pmTiming: (timing['pm'] ?? '').toString(),
      imageUrl: (json['image'] ?? json['cover_image'] ?? cover['src'] ?? '')
          .toString(),
      totalPrice: _toDouble(json['total_price']),
      productsCount: _toInt(json['products_count']),
      benefits: rawBenefits is List
          ? rawBenefits.map((e) => e.toString()).toList()
          : const [],
      steps: rawSteps is List
          ? rawSteps
              .whereType<Map>()
              .map((e) => PresetRoutineStepModel.fromJson(
                    Map<String, dynamic>.from(e),
                  ))
              .toList()
          : const [],
    );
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
