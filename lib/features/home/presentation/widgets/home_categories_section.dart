import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/home/domain/entities/category_entity.dart';
import 'package:k_code/features/home/presentation/widgets/home_section_header_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_see_more_button.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomeCategoriesSection extends StatefulWidget {
  final List<CategoryEntity> categories;
  final int? selectedCategoryId;
  final ValueChanged<int> onSelectCategory;

  const HomeCategoriesSection({
    super.key,
    required this.categories,
    required this.selectedCategoryId,
    required this.onSelectCategory,
  });

  @override
  State<HomeCategoriesSection> createState() => _HomeCategoriesSectionState();
}

class _HomeCategoriesSectionState extends State<HomeCategoriesSection> {
  static const int _collapsedCount = 6;
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final hasMore = widget.categories.length > _collapsedCount;
    final visibleCategories = (_isExpanded || !hasMore)
        ? widget.categories
        : widget.categories.take(_collapsedCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeaderWidget(
          title: LocaleKeys.homeShopByCategory,
          subtitle: LocaleKeys.homeShopByCategorySubtitle,
        ),
        14.szH,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: visibleCategories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 0.95,
            ),
            itemBuilder: (context, index) {
              final cat = visibleCategories[index];
              final isSelected = cat.id == widget.selectedCategoryId;
              final imageUrl = cat.imageUrl;

              return InkWell(
                onTap: () => widget.onSelectCategory(cat.id),
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.berryColor
                        : AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.berryColor
                          : AppColors.borderColor.withValues(alpha: 0.6),
                      width: 1.w,
                    ),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 6.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (imageUrl != null && imageUrl.isNotEmpty) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: CachedNetworkImage(
                            imageUrl: imageUrl,
                            width: 42.w,
                            height: 42.w,
                            fit: BoxFit.cover,
                            placeholder: (_, _) => Container(
                              width: 42.w,
                              height: 42.w,
                              color: AppColors.surfaceWarmColor,
                            ),
                            errorWidget: (_, _, _) => const SizedBox.shrink(),
                          ),
                        ),
                        6.szH,
                      ],
                      Text(
                        cat.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: getTextStyle().s11.copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: isSelected
                                  ? AppColors.whiteColor
                                  : AppColors.textPrimaryColor,
                            ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        if (hasMore)
          HomeSeeMoreButton(
            isExpanded: _isExpanded,
            onTap: () => setState(() => _isExpanded = !_isExpanded),
          ),
      ],
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}
