class LoyaltyTierModel {
  final int id;
  final String name;
  final String description;
  final String policy;
  final int minPoints;
  final int? maxPoints;
  final String icon;
  final int sortOrder;

  const LoyaltyTierModel({
    required this.id,
    required this.name,
    required this.description,
    required this.policy,
    required this.minPoints,
    this.maxPoints,
    required this.icon,
    required this.sortOrder,
  });

  factory LoyaltyTierModel.fromJson(Map<String, dynamic> json) {
    return LoyaltyTierModel(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      policy: json['policy']?.toString() ?? '',
      minPoints: json['min_points'] is int
          ? json['min_points'] as int
          : int.tryParse(json['min_points']?.toString() ?? '') ?? 0,
      maxPoints: json['max_points'] != null
          ? (json['max_points'] is int
              ? json['max_points'] as int
              : int.tryParse(json['max_points']?.toString() ?? ''))
          : null,
      icon: json['icon']?.toString() ?? '⭐',
      sortOrder: json['sort_order'] is int
          ? json['sort_order'] as int
          : int.tryParse(json['sort_order']?.toString() ?? '') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'policy': policy,
      'min_points': minPoints,
      'max_points': maxPoints,
      'icon': icon,
      'sort_order': sortOrder,
    };
  }
}
