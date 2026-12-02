import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_state.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/home/presentation/widgets/home_product_card_widget.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/enums/logic_enum.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';
import 'package:k_code/src/core/widgets/state_builder_widget.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final cubit = context.read<FavoritesCubit>();

        return AppScaffold(
          backgroundColor: AppColors.canvasColor,
          safeTop: true,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.navWishlist,
                      style: getTextStyle().s20.w700.textPrimaryColor,
                    ),
                    if (state.products.isNotEmpty)
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        child: Text(
                          '${state.products.length}',
                          style:
                              getTextStyle().s11.w700.textSecondaryColor,
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: StateBuilderWidget(
                  requestState: _mapStatus(state.status),
                  onLoading: () => Center(
                    child: CircularProgressIndicator(
                      color: AppColors.berryColor,
                      strokeWidth: 2.4.w,
                    ),
                  ),
                  onLoaded: () => state.products.isEmpty
                      ? _buildEmpty()
                      : _buildGrid(context, state.products, cubit),
                  onError: () => _buildError(context, state, cubit),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGrid(
    BuildContext context,
    List<ProductEntity> products,
    FavoritesCubit cubit,
  ) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      physics: const BouncingScrollPhysics(),
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 14.h,
        childAspectRatio: 0.46,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return HomeProductCardWidget(
          product: product,
          isFavorite: true,
          onToggleFavorite: () => cubit.toggleFavorite(product),
          onAddToCart: () {},
        );
      },
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border_rounded,
            size: 48.sp,
            color: AppColors.berryColor,
          ),
          12.szH,
          Text(
            LocaleKeys.noDataFound,
            style: getTextStyle().s14.w500.textSecondaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildError(
    BuildContext context,
    FavoritesState state,
    FavoritesCubit cubit,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 40.sp,
            color: AppColors.berryColor,
          ),
          12.szH,
          Text(
            state.errorMessage ?? LocaleKeys.serverError,
            textAlign: TextAlign.center,
            style: getTextStyle().s13.w500.textPrimaryColor,
          ),
          16.szH,
          SizedBox(
            height: 42.h,
            child: ElevatedButton(
              onPressed: cubit.loadFavorites,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: AppColors.whiteColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Text(
                LocaleKeys.tryAgain,
                style: getTextStyle().whiteColor.s13.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  RequestState _mapStatus(FavoritesStatus status) => switch (status) {
        FavoritesStatus.initial => RequestState.init,
        FavoritesStatus.loading => RequestState.loading,
        FavoritesStatus.loaded => RequestState.loaded,
        FavoritesStatus.error => RequestState.error,
      };
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}