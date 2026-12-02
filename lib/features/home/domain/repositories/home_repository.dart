import 'package:k_code/features/home/domain/entities/brand_entity.dart';
import 'package:k_code/features/home/domain/entities/category_entity.dart';
import 'package:k_code/features/home/domain/entities/faq_entity.dart';
import 'package:k_code/features/home/domain/entities/preset_routine_entity.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

abstract class HomeRepository {
  Future<Result<List<ProductEntity>, Failure>> getBestSellers();

  Future<Result<List<ProductEntity>, Failure>> getSpecialOffers();

  Future<Result<List<CategoryEntity>, Failure>> getCategories();

  Future<Result<List<BrandEntity>, Failure>> getTopBrands();

  Future<Result<List<FaqEntity>, Failure>> getFaqs();

  Future<Result<String, Failure>> getAnnouncement();

  Future<Result<bool, Failure>> subscribeNewsletter(String email);

  Future<Result<List<PresetRoutineEntity>, Failure>> getPresetRoutines();

  Future<Result<List<PresetRoutineEntity>, Failure>> getMenPresetRoutines();

  Future<Result<PresetRoutineEntity, Failure>> getPresetRoutineDetail(
    String slug,
  );
}