import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:k_code/features/favorites/presentation/views/favorites_view.dart';
import 'package:k_code/features/home/presentation/views/home_view.dart';
import 'package:k_code/features/main_nav/presentation/cubit/main_nav_cubit.dart';
import 'package:k_code/features/main_nav/presentation/cubit/main_nav_state.dart';
import 'package:k_code/features/main_nav/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:k_code/features/profile/presentation/views/profile_tab_view.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';

class MainNavView extends StatelessWidget {
  const MainNavView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MainNavCubit(),
      child: BlocProvider.value(
        value: sl.get<FavoritesCubit>()..loadFavorites(),
        child: const _MainNavBody(),
      ),
    );
  }
}

class _MainNavBody extends StatelessWidget {
  const _MainNavBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainNavCubit, MainNavState>(
      builder: (context, state) {
        final cubit = context.read<MainNavCubit>();

        final pages = [
          HomeView(
            onCartTap: () => cubit.changeTab(MainNavTab.cart),
            onWishlistTap: () => cubit.changeTab(MainNavTab.wishlist),
            onProfileTap: () => cubit.changeTab(MainNavTab.profile),
          ),
          _PlaceholderView(
            title: LocaleKeys.navCategories,
            icon: Icons.grid_view_rounded,
          ),
          const FavoritesView(),
          _PlaceholderView(
            title: LocaleKeys.navCart,
            icon: Icons.shopping_bag_rounded,
          ),
          const ProfileTabView(),
        ];

        return AppScaffold(
          backgroundColor: AppColors.canvasColor,
          safeBottom: false,
          body: IndexedStack(
            index: state.currentTab.index,
            children: pages,
          ),
          bottomNavigationBar: CustomBottomNavBar(
            currentTab: state.currentTab,
            cartCount: state.cartItemCount,
            onTabSelected: cubit.changeTab,
          ),
        );
      },
    );
  }
}

class _PlaceholderView extends StatelessWidget {
  final String title;
  final IconData icon;

  const _PlaceholderView({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      backgroundColor: AppColors.canvasColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 48,
              color: AppColors.berryColor,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: getTextStyle().s16.w600.textPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
