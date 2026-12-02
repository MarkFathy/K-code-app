import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_state.dart';
import 'package:k_code/features/home/presentation/cubit/home_cubit.dart';
import 'package:k_code/features/home/presentation/cubit/home_state.dart';
import 'package:k_code/features/home/presentation/widgets/home_announcement_bar_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_app_bar_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_best_sellers_section.dart';
import 'package:k_code/features/home/presentation/widgets/home_brands_section.dart';
import 'package:k_code/features/home/presentation/widgets/home_categories_section.dart';
import 'package:k_code/features/home/presentation/widgets/home_customer_satisfaction_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_faq_section.dart';
import 'package:k_code/features/home/presentation/widgets/home_features_section.dart';
import 'package:k_code/features/home/presentation/widgets/home_footer_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_hero_banner_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_newsletter_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_promo_banner_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_routines_section.dart';
import 'package:k_code/features/home/presentation/widgets/home_search_bar_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_shimmer_widget.dart';
import 'package:k_code/features/products/presentation/views/products_view.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';
import 'package:k_code/src/core/widgets/buttons/scroll_to_top_button.dart';
import 'package:k_code/src/core/widgets/state_builder_widget.dart';

class HomeView extends StatefulWidget {
  final VoidCallback? onCartTap;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onProfileTap;

  const HomeView({
    super.key,
    this.onCartTap,
    this.onWishlistTap,
    this.onProfileTap,
  });

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeCubit>(),
      child: AppScaffold(
        backgroundColor: AppColors.canvasColor,
        safeTop: true,
        floatingActionButton: ScrollToTopButton(controller: _scrollController),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return SingleChildScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HomeAnnouncementBarWidget(text: state.announcementText),
                  const HomeAppBarWidget(),
                  const HomeSearchBarWidget(),
                  const HomeHeroBannerWidget(),
                  StateBuilderWidget(
                    requestState: state.requestState,
                    onLoading: _buildLoading,
                    onLoaded: () => _buildDynamicSections(context, state),
                    onError: () => _buildError(context, state),
                  ),
                  const HomeNewsletterWidget(),
                  24.szH,
                  const HomeFooterWidget(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDynamicSections(BuildContext context, HomeState state) {
    final cubit = context.read<HomeCubit>();
    final favoritesCubit = context.read<FavoritesCubit>();

    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, favState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HomeBestSellersSection(
              products: state.bestSellers,
              favoriteProductIds: favState.favoriteIds,
              onToggleFavorite: (productId) {
                final product = state.bestSellers
                    .firstWhere((p) => p.id == productId);
                favoritesCubit.toggleFavorite(product);
              },
              onAddToCart: (_) {},
              onViewAll: () => Go.to(const ProductsView()),
            ),
            24.szH,
            HomeCategoriesSection(
              categories: state.categories,
              selectedCategoryId: state.selectedCategoryId,
              onSelectCategory: cubit.selectCategory,
            ),
            24.szH,
            const HomePromoBannerWidget(),
            24.szH,
            HomeBrandsSection(brands: state.brands),
            24.szH,
            HomeRoutinesSection(
              title: LocaleKeys.homeCuratedRoutinesTitle,
              subtitle: LocaleKeys.homeCuratedRoutinesSubtitle,
              routines: state.presetRoutines,
            ),
            24.szH,
            HomeRoutinesSection(
              title: LocaleKeys.homeMenRoutinesTitle,
              subtitle: LocaleKeys.homeMenRoutinesSubtitle,
              routines: state.menRoutines,
              isMenSection: true,
            ),
            24.szH,
            const HomeFeaturesSection(),
            24.szH,
            const HomeCustomerSatisfactionWidget(),
            24.szH,
            HomeFaqSection(
              faqs: state.faqs,
              expandedFaqId: state.expandedFaqId,
              onToggleFaq: cubit.toggleFaq,
            ),
            24.szH,
          ],
        );
      },
    );
  }

  Widget _buildLoading() => const HomeShimmerWidget();

  Widget _buildError(BuildContext context, HomeState state) {
    final cubit = context.read<HomeCubit>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 60.h),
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
              onPressed: cubit.loadHomeData,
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
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}