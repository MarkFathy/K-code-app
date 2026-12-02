import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/main_nav/presentation/cubit/main_nav_state.dart';
import 'package:k_code/features/main_nav/presentation/widgets/nav_item_widget.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';

class CustomBottomNavBar extends StatelessWidget {
  final MainNavTab currentTab;
  final ValueChanged<MainNavTab> onTabSelected;
  final int cartCount;

  const CustomBottomNavBar({
    super.key,
    required this.currentTab,
    required this.onTabSelected,
    this.cartCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        border: Border(
          top: BorderSide(
            color: AppColors.borderColor.withValues(alpha: 0.6),
            width: 1.w,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        bottom: true,
        child: SizedBox(
          height: 56.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              NavItemWidget(
                icon: Icons.home_outlined,
                activeIcon: Icons.home_rounded,
                label: LocaleKeys.navHome,
                isSelected: currentTab == MainNavTab.home,
                onTap: () => onTabSelected(MainNavTab.home),
              ),
              NavItemWidget(
                icon: Icons.grid_view_outlined,
                activeIcon: Icons.grid_view_rounded,
                label: LocaleKeys.navCategories,
                isSelected: currentTab == MainNavTab.categories,
                onTap: () => onTabSelected(MainNavTab.categories),
              ),
              NavItemWidget(
                icon: Icons.favorite_outline_rounded,
                activeIcon: Icons.favorite_rounded,
                label: LocaleKeys.navWishlist,
                isSelected: currentTab == MainNavTab.wishlist,
                onTap: () => onTabSelected(MainNavTab.wishlist),
              ),
              NavItemWidget(
                icon: Icons.shopping_bag_outlined,
                activeIcon: Icons.shopping_bag_rounded,
                label: LocaleKeys.navCart,
                isSelected: currentTab == MainNavTab.cart,
                badgeCount: cartCount,
                onTap: () => onTabSelected(MainNavTab.cart),
              ),
              NavItemWidget(
                icon: Icons.person_outline_rounded,
                activeIcon: Icons.person_rounded,
                label: LocaleKeys.navProfile,
                isSelected: currentTab == MainNavTab.profile,
                onTap: () => onTabSelected(MainNavTab.profile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
