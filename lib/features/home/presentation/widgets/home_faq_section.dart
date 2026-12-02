import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/home/domain/entities/faq_entity.dart';
import 'package:k_code/features/home/presentation/widgets/home_section_header_widget.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomeFaqSection extends StatelessWidget {
  final List<FaqEntity> faqs;
  final int? expandedFaqId;
  final ValueChanged<int> onToggleFaq;

  const HomeFaqSection({
    super.key,
    required this.faqs,
    required this.expandedFaqId,
    required this.onToggleFaq,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeaderWidget(
          title: LocaleKeys.homeFaqTitle,
          subtitle: LocaleKeys.homeFaqSubtitle,
        ),
        14.szH,
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          itemCount: faqs.length,
          separatorBuilder: (context, index) => 10.szH,
          itemBuilder: (context, index) {
            final faq = faqs[index];
            final isExpanded = faq.id == expandedFaqId;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isExpanded
                      ? AppColors.berryColor
                      : AppColors.borderColor.withValues(alpha: 0.6),
                  width: 1.w,
                ),
              ),
              child: InkWell(
                onTap: () => onToggleFaq(faq.id),
                borderRadius: BorderRadius.circular(12.r),
                child: Padding(
                  padding: EdgeInsets.all(14.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              faq.question,
                              style: getTextStyle().s13.w600.textPrimaryColor,
                            ),
                          ),
                          Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            size: 20.sp,
                            color: isExpanded
                                ? AppColors.berryColor
                                : AppColors.textSecondaryColor,
                          ),
                        ],
                      ),
                      if (isExpanded) ...[
                        10.szH,
                        Text(
                          faq.answer,
                          style: getTextStyle()
                              .s12
                              .w400
                              .copyWith(height: 1.5)
                              .textSecondaryColor,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}
