import 'package:equatable/equatable.dart';

class SkinTypeEntity extends Equatable {
  final int id;
  final String name;
  final String? description;
  final String? image;

  const SkinTypeEntity({
    required this.id,
    required this.name,
    this.description,
    this.image,
  });

  @override
  List<Object?> get props => [id, name, description, image];
}
