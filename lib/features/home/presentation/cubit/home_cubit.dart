import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:k_code/features/home/domain/entities/brand_entity.dart';
import 'package:k_code/features/home/domain/entities/category_entity.dart';
import 'package:k_code/features/home/domain/entities/faq_entity.dart';
import 'package:k_code/features/home/domain/entities/preset_routine_entity.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/home/domain/usecases/get_announcement_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_best_sellers_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_faqs_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_men_preset_routines_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_preset_routines_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_special_offers_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_top_brands_usecase.dart';
import 'package:k_code/features/home/domain/usecases/subscribe_newsletter_usecase.dart';
import 'package:k_code/features/home/presentation/cubit/home_state.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetBestSellersUseCase getBestSellers;
  final GetSpecialOffersUseCase getSpecialOffers;
  final GetCategoriesUseCase getCategories;
  final GetTopBrandsUseCase getTopBrands;
  final GetFaqsUseCase getFaqs;
  final GetPresetRoutinesUseCase getPresetRoutines;
  final GetMenPresetRoutinesUseCase getMenPresetRoutines;
  final GetAnnouncementUseCase getAnnouncement;
  final SubscribeNewsletterUseCase subscribeNewsletterUseCase;

  HomeCubit({
    required this.getBestSellers,
    required this.getSpecialOffers,
    required this.getCategories,
    required this.getTopBrands,
    required this.getFaqs,
    required this.getPresetRoutines,
    required this.getMenPresetRoutines,
    required this.getAnnouncement,
    required this.subscribeNewsletterUseCase,
  }) : super(const HomeState()) {
    loadHomeData();
  }

  @override
  void emit(HomeState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> loadHomeData() async {
    emit(state.copyWith(status: HomeStatus.loading, clearError: true));

    final results = await Future.wait([
      getBestSellers(),
      getSpecialOffers(),
      getCategories(),
      getTopBrands(),
      getFaqs(),
      getPresetRoutines(),
      getMenPresetRoutines(),
    ]);

    final bestSellersResult = results[0] as Result<List<ProductEntity>, Failure>;
    final offersResult = results[1] as Result<List<ProductEntity>, Failure>;
    final categoriesResult =
        results[2] as Result<List<CategoryEntity>, Failure>;
    final brandsResult = results[3] as Result<List<BrandEntity>, Failure>;
    final faqsResult = results[4] as Result<List<FaqEntity>, Failure>;
    final presetRoutinesResult =
        results[5] as Result<List<PresetRoutineEntity>, Failure>;
    final menRoutinesResult =
        results[6] as Result<List<PresetRoutineEntity>, Failure>;

    var bestSellers = <ProductEntity>[];
    var specialOffers = <ProductEntity>[];
    var categories = <CategoryEntity>[];
    var brands = <BrandEntity>[];
    var faqs = <FaqEntity>[];
    var presetRoutines = <PresetRoutineEntity>[];
    var menRoutines = <PresetRoutineEntity>[];
    String? errorMessage;

    bestSellersResult.when(
      (value) => bestSellers = value,
      (failure) => errorMessage = failure.serverException.message,
    );
    offersResult.when(
      (value) => specialOffers = value,
      (failure) => errorMessage ??= failure.serverException.message,
    );
    categoriesResult.when(
      (value) => categories = value,
      (failure) => errorMessage ??= failure.serverException.message,
    );
    brandsResult.when(
      (value) => brands = value,
      (failure) => errorMessage ??= failure.serverException.message,
    );
    faqsResult.when(
      (value) => faqs = value,
      (failure) => errorMessage ??= failure.serverException.message,
    );
    presetRoutinesResult.when(
      (value) => presetRoutines = value,
      (_) {},
    );
    menRoutinesResult.when(
      (value) => menRoutines = value,
      (_) {},
    );

    final hasData = bestSellers.isNotEmpty ||
        specialOffers.isNotEmpty ||
        categories.isNotEmpty ||
        brands.isNotEmpty ||
        faqs.isNotEmpty ||
        presetRoutines.isNotEmpty ||
        menRoutines.isNotEmpty;

    if (!hasData && errorMessage != null) {
      emit(state.copyWith(status: HomeStatus.error, errorMessage: errorMessage));
      return;
    }

    emit(state.copyWith(
      status: HomeStatus.loaded,
      bestSellers: bestSellers,
      specialOffers: specialOffers,
      categories: categories,
      brands: brands,
      faqs: faqs,
      presetRoutines: presetRoutines,
      menRoutines: menRoutines,
      clearError: true,
    ));

    loadAnnouncement();
  }

  Future<void> loadAnnouncement() async {
    final result = await getAnnouncement();
    result.when(
      (text) {
        if (text.isNotEmpty) {
          emit(state.copyWith(announcementText: text));
        }
      },
      (_) {},
    );
  }

  Future<bool> subscribeNewsletter(String email) async {
    final result = await subscribeNewsletterUseCase(email);
    return result.when(
      (_) => true,
      (failure) {
        emit(state.copyWith(errorMessage: failure.serverException.message));
        return false;
      },
    );
  }

  void selectCategory(int? categoryId) {
    emit(state.copyWith(selectedCategoryId: categoryId));
  }

  void toggleFaq(int faqId) {
    if (state.expandedFaqId == faqId) {
      emit(state.copyWith(clearExpandedFaq: true));
    } else {
      emit(state.copyWith(expandedFaqId: faqId));
    }
  }
}