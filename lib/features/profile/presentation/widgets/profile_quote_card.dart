import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/widgets/custom_messages.dart';

class ProfileQuoteCard extends StatelessWidget {
  final String? quote;

  const ProfileQuoteCard({super.key, this.quote});

  void _showEditQuoteSheet(BuildContext context) {
    final controller = TextEditingController(text: quote ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          padding: EdgeInsets.only(
            left: 20.w,
            right: 20.w,
            top: 20.h,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.borderColor,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              16.szH,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'مقولة العناية اليومية (Beauty Motto)',
                    style: getTextStyle().s15.w700.textPrimaryColor,
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(ctx),
                    icon: Icon(Icons.close_rounded,
                        color: AppColors.textSecondaryColor, size: 20.sp),
                  ),
                ],
              ),
              8.szH,
              Text(
                'اكتبي مقولتك أو نصيحتك المفضلة للعناية بالبشرة (بحد أقصى 1000 حرف).',
                style: getTextStyle().s11.w400.textSecondaryColor,
              ),
              14.szH,
              TextField(
                controller: controller,
                maxLines: 3,
                maxLength: 1000,
                decoration: InputDecoration(
                  hintText: 'مثال: Glowing skin starts with consistency.',
                  hintStyle: getTextStyle().s12.w400.textSecondaryColor,
                  filled: true,
                  fillColor: AppColors.surfaceColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(color: AppColors.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(color: AppColors.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: const BorderSide(color: AppColors.berryColor),
                  ),
                ),
              ),
              16.szH,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.berryColor,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  onPressed: () async {
                    final text = controller.text.trim();
                    Navigator.pop(ctx);
                    final success =
                        await context.read<AuthCubit>().updateQuote(text);
                    if (success) {
                      MessageUtils.showSnackBar(
                        'تم تحديث مقولة العناية بنجاح',
                        backgroundColor: AppColors.berryColor,
                      );
                    }
                  },
                  child: Text(
                    'حفظ المقولة',
                    style: getTextStyle().s13.w700.whiteColor,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasQuote = quote != null && quote!.trim().isNotEmpty;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppColors.berryColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.format_quote_rounded,
              size: 18.sp,
              color: AppColors.berryColor,
            ),
          ),
          10.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'مقولة العناية بالبشرة',
                      style: getTextStyle().s11.w700.textPrimaryColor,
                    ),
                    InkWell(
                      onTap: () => _showEditQuoteSheet(context),
                      child: Text(
                        hasQuote ? 'تعديل' : 'إضافة',
                        style: getTextStyle().s10.w600.berryColor,
                      ),
                    ),
                  ],
                ),
                4.szH,
                Text(
                  hasQuote
                      ? '"$quote"'
                      : 'أضيفي فلسفتك أو مقولتك الخاصة في العناية بالبشرة هنا.',
                  style: getTextStyle().s11.w400.copyWith(
                        color: hasQuote
                            ? AppColors.textPrimaryColor
                            : AppColors.textSecondaryColor,
                        fontStyle:
                            hasQuote ? FontStyle.italic : FontStyle.normal,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
