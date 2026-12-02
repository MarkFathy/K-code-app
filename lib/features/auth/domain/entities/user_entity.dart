import 'package:equatable/equatable.dart';
import 'package:k_code/features/auth/domain/entities/skin_type_entity.dart';

class UserEntity extends Equatable {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String? birthDate;
  final int? skinTypeId;
  final SkinTypeEntity? skinType;
  final String? avatarUrl;
  final int points;
  final bool isVerified;
  final String? quote;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.birthDate,
    this.skinTypeId,
    this.skinType,
    this.avatarUrl,
    this.points = 0,
    this.isVerified = false,
    this.quote,
  });

  UserEntity copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? birthDate,
    int? skinTypeId,
    SkinTypeEntity? skinType,
    String? avatarUrl,
    int? points,
    bool? isVerified,
    String? quote,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      birthDate: birthDate ?? this.birthDate,
      skinTypeId: skinTypeId ?? this.skinTypeId,
      skinType: skinType ?? this.skinType,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      points: points ?? this.points,
      isVerified: isVerified ?? this.isVerified,
      quote: quote ?? this.quote,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    birthDate,
    skinTypeId,
    skinType,
    avatarUrl,
    points,
    isVerified,
    quote,
  ];
}
