import 'package:equatable/equatable.dart';

class BrandEntity extends Equatable {
  final int id;
  final String name;
  final String origin;
  final String? imageUrl;

  const BrandEntity({
    required this.id,
    required this.name,
    this.origin = 'Korea',
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, origin, imageUrl];
}
