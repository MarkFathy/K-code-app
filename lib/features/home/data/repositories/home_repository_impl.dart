import 'package:k_code/features/home/data/datasources/home_remote_data_source.dart';
import 'package:k_code/features/home/domain/entities/brand_entity.dart';
import 'package:k_code/features/home/domain/entities/category_entity.dart';
import 'package:k_code/features/home/domain/entities/faq_entity.dart';
import 'package:k_code/features/home/domain/entities/preset_routine_entity.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/src/core/error/exceptions.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  const HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<List<ProductEntity>, Failure>> getBestSellers() async {
    try {
      final response = await remoteDataSource.getBestSellers();
      return Success(response.data ?? <ProductEntity>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<List<ProductEntity>, Failure>> getSpecialOffers() async {
    try {
      final response = await remoteDataSource.getSpecialOffers();
      return Success(response.data ?? <ProductEntity>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<List<CategoryEntity>, Failure>> getCategories() async {
    try {
      final response = await remoteDataSource.getCategories();
      return Success(response.data ?? <CategoryEntity>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<List<BrandEntity>, Failure>> getTopBrands() async {
    try {
      final response = await remoteDataSource.getTopBrands();
      return Success(response.data ?? <BrandEntity>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<List<FaqEntity>, Failure>> getFaqs() async {
    try {
      final response = await remoteDataSource.getFaqs();
      return Success(response.data ?? <FaqEntity>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<String, Failure>> getAnnouncement() async {
    try {
      final response = await remoteDataSource.getAnnouncement();
      return Success(response.data ?? '');
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<bool, Failure>> subscribeNewsletter(String email) async {
    try {
      await remoteDataSource.subscribeNewsletter(email);
      return const Success(true);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<List<PresetRoutineEntity>, Failure>> getPresetRoutines() async {
    try {
      final response = await remoteDataSource.getPresetRoutines();
      return Success(response.data ?? <PresetRoutineEntity>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<List<PresetRoutineEntity>, Failure>>
      getMenPresetRoutines() async {
    try {
      final response = await remoteDataSource.getMenPresetRoutines();
      return Success(response.data ?? <PresetRoutineEntity>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<PresetRoutineEntity, Failure>> getPresetRoutineDetail(
    String slug,
  ) async {
    try {
      final response = await remoteDataSource.getPresetRoutineDetail(slug);
      final routine = response.data;
      if (routine == null) {
        return Error(
          Failure(ServerException(404, false, response.message ?? '', null, null)),
        );
      }
      return Success(routine);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }
}