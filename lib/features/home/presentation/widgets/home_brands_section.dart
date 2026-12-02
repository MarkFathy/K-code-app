import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/home/domain/entities/brand_entity.dart';
import 'package:k_code/features/home/presentation/widgets/home_section_header_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_see_more_button.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomeBrandsSection extends StatefulWidget {
  final List<BrandEntity> brands;

  const HomeBrandsSection({super.key, required this.brands});

  @override
  State<HomeBrandsSection> createState() => _HomeBrandsSectionState();
}

class _HomeBrandsSectionState extends State<HomeBrandsSection> {
  static const int _collapsedCount = 6;
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final hasMore = widget.brands.length > _collapsedCount;
    final visibleBrands = (_isExpanded || !hasMore)
        ? widget.brands
        : widget.brands.take(_collapsedCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeaderWidget(
          title: LocaleKeys.homeTopBrands,
          subtitle: LocaleKeys.homeTopBrandsSubtitle,
        ),
        14.szH,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: visibleBrands.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 10.h,
              childAspectRatio: 1.9,
            ),
            itemBuilder: (context, index) {
              final brand = visibleBrands[index];
              final imageUrl = brand.imageUrl;

              return Container(
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.borderColor.withValues(alpha: 0.6),
                    width: 1.w,
                  ),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Center(
                  child: (imageUrl != null && imageUrl.isNotEmpty)
                      ? CachedNetworkImage(
                          imageUrl: imageUrl,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.contain,
                          placeholder: (_, _) => Container(
                            decoration: BoxDecoration(
                              color: AppColors.surfaceWarmColor,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                          errorWidget: (_, _, _) => Text(
                            brand.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: getTextStyle().s13.w700.textPrimaryColor,
                          ),
                        )
                      : Text(
                          brand.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: getTextStyle().s13.w700.textPrimaryColor,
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
