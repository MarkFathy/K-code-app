import 'package:k_code/features/profile/data/models/loyalty_tier_model.dart';

class LoyaltyLedgerItemModel {
  final int id;
  final int points;
  final String? type;
  final String? description;
  final String? createdAt;

  const LoyaltyLedgerItemModel({
    required this.id,
    required this.points,
    this.type,
    this.description,
    this.createdAt,
  });

  factory LoyaltyLedgerItemModel.fromJson(Map<String, dynamic> json) {
    return LoyaltyLedgerItemModel(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      points: json['points'] is int
          ? json['points'] as int
          : int.tryParse(json['points']?.toString() ?? '') ?? 0,
      type: json['type']?.toString(),
      description: json['description']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'points': points,
      'type': type,
      'description': description,
      'created_at': createdAt,
    };
  }
}

class LoyaltyProfileModel {
  final int points;
  final LoyaltyTierModel? currentLevel;
  final LoyaltyTierModel? nextLevel;
  final double progress;
  final int pointsToNextLevel;
  final List<LoyaltyLedgerItemModel> ledger;

  const LoyaltyProfileModel({
    required this.points,
    this.currentLevel,
    this.nextLevel,
    this.progress = 0.0,
    this.pointsToNextLevel = 0,
    this.ledger = const [],
  });

  /// In OMR: 100 points = 1.000 OMR
  double get omrValue => points / 100.0;

  factory LoyaltyProfileModel.fromJson(
    Map<String, dynamic> json, {
    List<LoyaltyTierModel> availableTiers = const [],
  }) {
    final rawPoints = json['points'] ?? json['total_points'] ?? json['balance'];
    final points = rawPoints is int
        ? rawPoints
        : int.tryParse(rawPoints?.toString() ?? '') ?? 0;

    LoyaltyTierModel? current;
    LoyaltyTierModel? next;

    if (json['current_level'] is Map<String, dynamic>) {
      current = LoyaltyTierModel.fromJson(
          json['current_level'] as Map<String, dynamic>);
    }
    if (json['next_level'] is Map<String, dynamic>) {
      next = LoyaltyTierModel.fromJson(
          json['next_level'] as Map<String, dynamic>);
    }

    // If tiers were passed in or backend didn't nest current level
    if (current == null && availableTiers.isNotEmpty) {
      for (final tier in availableTiers) {
        if (points >= tier.minPoints &&
            (tier.maxPoints == null || points <= tier.maxPoints!)) {
          current = tier;
          break;
        }
      }
      current ??= availableTiers.first;
      final currentIndex = availableTiers.indexOf(current);
      if (currentIndex != -1 && currentIndex < availableTiers.length - 1) {
        next = availableTiers[currentIndex + 1];
      }
    }

    double progress = 0.0;
    int pointsNeeded = 0;
    if (current != null && next != null) {
      final span = next.minPoints - current.minPoints;
      final currentSpan = points - current.minPoints;
      if (span > 0) {
        progress = (currentSpan / span).clamp(0.0, 1.0);
      }
      pointsNeeded = (next.minPoints - points).clamp(0, 999999);
    } else if (current != null && current.maxPoints == null) {
      progress = 1.0;
      pointsNeeded = 0;
    }

    final rawLedger = json['ledger'] ?? json['history'] ?? json['transactions'];
    final List<LoyaltyLedgerItemModel> ledgerList = [];
    if (rawLedger is List) {
      for (final item in rawLedger) {
        if (item is Map<String, dynamic>) {
          ledgerList.add(LoyaltyLedgerItemModel.fromJson(item));
        }
      }
    }

    return LoyaltyProfileModel(
      points: points,
      currentLevel: current,
      nextLevel: next,
      progress: progress,
      pointsToNextLevel: pointsNeeded,
      ledger: ledgerList,
    );
  }
}
