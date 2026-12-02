import 'package:k_code/features/auth/data/models/skin_type_model.dart';
import 'package:k_code/features/auth/domain/entities/skin_type_entity.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    super.phone,
    super.birthDate,
    super.skinTypeId,
    super.skinType,
    super.avatarUrl,
    super.points = 0,
    super.isVerified = false,
    super.quote,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final rawSkinType = json['skin_type'];
    final SkinTypeModel? skinTypeModel;
    if (rawSkinType is Map<String, dynamic>) {
      skinTypeModel = SkinTypeModel.fromJson(rawSkinType);
    } else if (rawSkinType is String && rawSkinType.isNotEmpty) {
      final rawId = json['skin_type_id'];
      final sId = rawId is int ? rawId : int.tryParse(rawId?.toString() ?? '') ?? 0;
      skinTypeModel = SkinTypeModel(id: sId, name: rawSkinType);
    } else {
      skinTypeModel = null;
    }

    final isEmailVerified = json['email_verified_at'] != null;
    final isActive = json['is_active'] == true ||
        json['active'] == 1 ||
        json['active'] == '1' ||
        json['status'] == 'active';

    final rawPoints = json['points'] ?? json['loyalty_points'] ?? json['total_points'];

    return UserModel(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString(),
      birthDate: json['birth_date']?.toString(),
      skinTypeId: json['skin_type_id'] is int
          ? json['skin_type_id'] as int
          : int.tryParse(json['skin_type_id']?.toString() ?? ''),
      skinType: skinTypeModel,
      avatarUrl: (json['avatar_url'] ?? json['avatar'] ?? json['image'])?.toString(),
      points: rawPoints is int
          ? rawPoints
          : int.tryParse(rawPoints?.toString() ?? '') ?? 0,
      isVerified: isEmailVerified || isActive,
      quote: (json['quote'] ?? json['user_quote'])?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'birth_date': birthDate,
      'skin_type_id': skinTypeId,
      'avatar_url': avatarUrl,
      'points': points,
      'is_verified': isVerified,
      'quote': quote,
      if (skinType is SkinTypeModel)
        'skin_type': (skinType as SkinTypeModel).toJson(),
    };
  }

  @override
  UserModel copyWith({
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
    return UserModel(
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
}
