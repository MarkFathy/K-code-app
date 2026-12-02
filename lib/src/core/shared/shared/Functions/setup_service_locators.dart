import 'package:k_code/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:k_code/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:k_code/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/login_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/logout_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/register_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:k_code/features/favorites/data/datasources/favorites_remote_data_source.dart';
import 'package:k_code/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:k_code/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:k_code/features/favorites/domain/usecases/add_favorite_usecase.dart';
import 'package:k_code/features/favorites/domain/usecases/get_favorites_usecase.dart';
import 'package:k_code/features/favorites/domain/usecases/remove_favorite_usecase.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:k_code/features/home/data/datasources/home_remote_data_source.dart';
import 'package:k_code/features/home/data/repositories/home_repository_impl.dart';
import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/features/home/domain/usecases/get_announcement_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_best_sellers_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_faqs_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_men_preset_routines_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_preset_routine_detail_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_preset_routines_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_special_offers_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_top_brands_usecase.dart';
import 'package:k_code/features/home/domain/usecases/subscribe_newsletter_usecase.dart';
import 'package:k_code/features/home/presentation/cubit/home_cubit.dart';
import 'package:k_code/features/products/data/datasources/products_remote_data_source.dart';
import 'package:k_code/features/products/data/repositories/products_repository_impl.dart';
import 'package:k_code/features/products/domain/repositories/products_repository.dart';
import 'package:k_code/features/products/domain/usecases/get_product_details_usecase.dart';
import 'package:k_code/features/products/domain/usecases/get_products_usecase.dart';
import 'package:k_code/features/products/presentation/cubit/product_details_cubit.dart';
import 'package:k_code/features/products/presentation/cubit/products_cubit.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/core/network/dio_service.dart';
import 'package:k_code/src/core/network/network_service.dart';

void setUpServiceLocator() {
  setUpGeneralDependencies();
  setUpAuthDependencies();
  setUpHomeDependencies();
  setUpFavoritesDependencies();
  setUpProductsDependencies();
}

void setUpGeneralDependencies() {
  ConstantManager.serviceLocator.registerLazySingleton<NetworkService>(
    () => DioService(),
  );
}

void setUpAuthDependencies() {
  // Data sources
  ConstantManager.serviceLocator.registerLazySingleton<AuthLocalDataSource>(
    () => const AuthLocalDataSourceImpl(),
  );
  ConstantManager.serviceLocator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      ConstantManager.serviceLocator.get<NetworkService>(),
    ),
  );

  // Repository
  ConstantManager.serviceLocator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource:
          ConstantManager.serviceLocator.get<AuthRemoteDataSource>(),
      localDataSource:
          ConstantManager.serviceLocator.get<AuthLocalDataSource>(),
    ),
  );

  // Use cases
  ConstantManager.serviceLocator.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(ConstantManager.serviceLocator.get<AuthRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(ConstantManager.serviceLocator.get<AuthRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<VerifyOtpUseCase>(
    () =>
        VerifyOtpUseCase(ConstantManager.serviceLocator.get<AuthRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<ResendOtpUseCase>(
    () =>
        ResendOtpUseCase(ConstantManager.serviceLocator.get<AuthRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(ConstantManager.serviceLocator.get<AuthRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<GetProfileUseCase>(
    () =>
        GetProfileUseCase(ConstantManager.serviceLocator.get<AuthRepository>()),
  );

  // Cubit
  ConstantManager.serviceLocator.registerLazySingleton<AuthCubit>(
    () => AuthCubit(
      loginUseCase: ConstantManager.serviceLocator.get<LoginUseCase>(),
      registerUseCase: ConstantManager.serviceLocator.get<RegisterUseCase>(),
      verifyOtpUseCase: ConstantManager.serviceLocator.get<VerifyOtpUseCase>(),
      resendOtpUseCase: ConstantManager.serviceLocator.get<ResendOtpUseCase>(),
      logoutUseCase: ConstantManager.serviceLocator.get<LogoutUseCase>(),
      getProfileUseCase: ConstantManager.serviceLocator.get<GetProfileUseCase>(),
      authRepository: ConstantManager.serviceLocator.get<AuthRepository>(),
    ),
  );
}

void setUpHomeDependencies() {
  // Data source
  ConstantManager.serviceLocator.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(
      ConstantManager.serviceLocator.get<NetworkService>(),
    ),
  );

  // Repository
  ConstantManager.serviceLocator.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(
      remoteDataSource:
          ConstantManager.serviceLocator.get<HomeRemoteDataSource>(),
    ),
  );

  // Use cases
  ConstantManager.serviceLocator.registerLazySingleton<GetBestSellersUseCase>(
    () => GetBestSellersUseCase(ConstantManager.serviceLocator.get<HomeRepository>()),
  );
  ConstantManager.serviceLocator
      .registerLazySingleton<GetSpecialOffersUseCase>(
    () => GetSpecialOffersUseCase(
        ConstantManager.serviceLocator.get<HomeRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(
        ConstantManager.serviceLocator.get<HomeRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<GetTopBrandsUseCase>(
    () => GetTopBrandsUseCase(
        ConstantManager.serviceLocator.get<HomeRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<GetFaqsUseCase>(
    () =>
        GetFaqsUseCase(ConstantManager.serviceLocator.get<HomeRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<GetAnnouncementUseCase>(
    () => GetAnnouncementUseCase(
        ConstantManager.serviceLocator.get<HomeRepository>()),
  );
  ConstantManager.serviceLocator
      .registerLazySingleton<SubscribeNewsletterUseCase>(
    () => SubscribeNewsletterUseCase(
        ConstantManager.serviceLocator.get<HomeRepository>()),
  );
  ConstantManager.serviceLocator
      .registerLazySingleton<GetPresetRoutinesUseCase>(
    () => GetPresetRoutinesUseCase(
        ConstantManager.serviceLocator.get<HomeRepository>()),
  );
  ConstantManager.serviceLocator
      .registerLazySingleton<GetMenPresetRoutinesUseCase>(
    () => GetMenPresetRoutinesUseCase(
        ConstantManager.serviceLocator.get<HomeRepository>()),
  );
  ConstantManager.serviceLocator
      .registerLazySingleton<GetPresetRoutineDetailUseCase>(
    () => GetPresetRoutineDetailUseCase(
        ConstantManager.serviceLocator.get<HomeRepository>()),
  );

  // Cubit
  ConstantManager.serviceLocator.registerFactory<HomeCubit>(
    () => HomeCubit(
      getBestSellers: ConstantManager.serviceLocator.get<GetBestSellersUseCase>(),
      getSpecialOffers:
          ConstantManager.serviceLocator.get<GetSpecialOffersUseCase>(),
      getCategories: ConstantManager.serviceLocator.get<GetCategoriesUseCase>(),
      getTopBrands: ConstantManager.serviceLocator.get<GetTopBrandsUseCase>(),
      getFaqs: ConstantManager.serviceLocator.get<GetFaqsUseCase>(),
      getPresetRoutines:
          ConstantManager.serviceLocator.get<GetPresetRoutinesUseCase>(),
      getMenPresetRoutines:
          ConstantManager.serviceLocator.get<GetMenPresetRoutinesUseCase>(),
      getAnnouncement:
          ConstantManager.serviceLocator.get<GetAnnouncementUseCase>(),
      subscribeNewsletterUseCase:
          ConstantManager.serviceLocator.get<SubscribeNewsletterUseCase>(),
    ),
  );
}

void setUpFavoritesDependencies() {
  // Data source
  ConstantManager.serviceLocator
      .registerLazySingleton<FavoritesRemoteDataSource>(
    () => FavoritesRemoteDataSourceImpl(
      ConstantManager.serviceLocator.get<NetworkService>(),
    ),
  );

  // Repository
  ConstantManager.serviceLocator.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(
      remoteDataSource:
          ConstantManager.serviceLocator.get<FavoritesRemoteDataSource>(),
    ),
  );

  // Use cases
  ConstantManager.serviceLocator.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(
        ConstantManager.serviceLocator.get<FavoritesRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<AddFavoriteUseCase>(
    () => AddFavoriteUseCase(
        ConstantManager.serviceLocator.get<FavoritesRepository>()),
  );
  ConstantManager.serviceLocator.registerLazySingleton<RemoveFavoriteUseCase>(
    () => RemoveFavoriteUseCase(
        ConstantManager.serviceLocator.get<FavoritesRepository>()),
  );

  // Cubit (shared singleton so home + wishlist stay in sync)
  ConstantManager.serviceLocator.registerLazySingleton<FavoritesCubit>(
    () => FavoritesCubit(
      getFavorites: ConstantManager.serviceLocator.get<GetFavoritesUseCase>(),
      addFavorite: ConstantManager.serviceLocator.get<AddFavoriteUseCase>(),
      removeFavorite:
          ConstantManager.serviceLocator.get<RemoveFavoriteUseCase>(),
    ),
  );
}

void setUpProductsDependencies() {
  // Data source
  ConstantManager.serviceLocator
      .registerLazySingleton<ProductsRemoteDataSource>(
    () => ProductsRemoteDataSourceImpl(
      ConstantManager.serviceLocator.get<NetworkService>(),
    ),
  );

  // Repository
  ConstantManager.serviceLocator.registerLazySingleton<ProductsRepository>(
    () => ProductsRepositoryImpl(
      remoteDataSource:
          ConstantManager.serviceLocator.get<ProductsRemoteDataSource>(),
    ),
  );

  // Use cases
  ConstantManager.serviceLocator.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(
        ConstantManager.serviceLocator.get<ProductsRepository>()),
  );
  ConstantManager.serviceLocator
      .registerLazySingleton<GetProductDetailsUseCase>(
    () => GetProductDetailsUseCase(
        ConstantManager.serviceLocator.get<ProductsRepository>()),
  );

  // Cubit
  ConstantManager.serviceLocator.registerFactory<ProductsCubit>(
    () => ProductsCubit(
      getProducts: ConstantManager.serviceLocator.get<GetProductsUseCase>(),
      getBrands: ConstantManager.serviceLocator.get<GetTopBrandsUseCase>(),
      getCategories: ConstantManager.serviceLocator.get<GetCategoriesUseCase>(),
      authRepository: ConstantManager.serviceLocator.get<AuthRepository>(),
    ),
  );
  ConstantManager.serviceLocator.registerFactory<ProductDetailsCubit>(
    () => ProductDetailsCubit(
      getProductDetails:
          ConstantManager.serviceLocator.get<GetProductDetailsUseCase>(),
      getProducts: ConstantManager.serviceLocator.get<GetProductsUseCase>(),
    ),
  );
}
