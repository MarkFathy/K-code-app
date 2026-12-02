import 'package:equatable/equatable.dart';
import 'package:k_code/features/home/domain/entities/brand_entity.dart';
import 'package:k_code/features/home/domain/entities/category_entity.dart';
import 'package:k_code/features/home/domain/entities/faq_entity.dart';
import 'package:k_code/features/home/domain/entities/preset_routine_entity.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/src/core/enums/logic_enum.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<ProductEntity> bestSellers;
  final List<ProductEntity> specialOffers;
  final List<CategoryEntity> categories;
  final List<BrandEntity> brands;
  final List<FaqEntity> faqs;
  final List<PresetRoutineEntity> presetRoutines;
  final List<PresetRoutineEntity> menRoutines;
  final String announcementText;
  final int? selectedCategoryId;
  final int? expandedFaqId;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.bestSellers = const [],
    this.specialOffers = const [],
    this.categories = const [],
    this.brands = const [],
    this.faqs = const [],
    this.presetRoutines = const [],
    this.menRoutines = const [],
    this.announcementText = '',
    this.selectedCategoryId,
    this.expandedFaqId,
    this.errorMessage,
  });

  RequestState get requestState => switch (status) {
        HomeStatus.initial => RequestState.init,
        HomeStatus.loading => RequestState.loading,
        HomeStatus.loaded => RequestState.loaded,
        HomeStatus.error => RequestState.error,
      };

  HomeState copyWith({
    HomeStatus? status,
    List<ProductEntity>? bestSellers,
    List<ProductEntity>? specialOffers,
    List<CategoryEntity>? categories,
    List<BrandEntity>? brands,
    List<FaqEntity>? faqs,
    List<PresetRoutineEntity>? presetRoutines,
    List<PresetRoutineEntity>? menRoutines,
    String? announcementText,
    int? selectedCategoryId,
    int? expandedFaqId,
    String? errorMessage,
    bool clearExpandedFaq = false,
    bool clearError = false,
  }) {
    return HomeState(
      status: status ?? this.status,
      bestSellers: bestSellers ?? this.bestSellers,
      specialOffers: specialOffers ?? this.specialOffers,
      categories: categories ?? this.categories,
      brands: brands ?? this.brands,
      faqs: faqs ?? this.faqs,
      presetRoutines: presetRoutines ?? this.presetRoutines,
      menRoutines: menRoutines ?? this.menRoutines,
      announcementText: announcementText ?? this.announcementText,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      expandedFaqId: clearExpandedFaq
          ? null
          : (expandedFaqId ?? this.expandedFaqId),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        bestSellers,
        specialOffers,
        categories,
        brands,
        faqs,
        presetRoutines,
        menRoutines,
        announcementText,
        selectedCategoryId,
        expandedFaqId,
        errorMessage,
      ];
}