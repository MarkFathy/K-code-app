import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/home/domain/entities/preset_routine_entity.dart';
import 'package:k_code/features/home/domain/usecases/get_preset_routine_detail_usecase.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/widgets/app_shimmer.dart';

class RoutineDetailSheet extends StatefulWidget {
  final PresetRoutineEntity routine;

  const RoutineDetailSheet({super.key, required this.routine});

  static Future<void> show(
    BuildContext context, {
    required PresetRoutineEntity routine,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => RoutineDetailSheet(routine: routine),
    );
  }

  @override
  State<RoutineDetailSheet> createState() => _RoutineDetailSheetState();
}

class _RoutineDetailSheetState extends State<RoutineDetailSheet> {
  late PresetRoutineEntity _routine;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _routine = widget.routine;
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    if (_routine.slug.isEmpty) {
      setState(() => _isLoading = false);
      return;
    }
    final result =
        await sl<GetPresetRoutineDetailUseCase>().call(_routine.slug);
    if (!mounted) return;
    result.when(
      (detail) => setState(() {
        _routine = detail;
        _isLoading = false;
      }),
      (failure) => setState(() {
        _error = failure.serverException.message;
        _isLoading = false;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            10.szH,
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.borderColor,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 8.w, 8.h),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _routine.title,
                      style: getTextStyle().s16.w700.textPrimaryColor,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            Divider(height: 1.h, color: AppColors.borderColor.withValues(alpha: 0.5)),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: EdgeInsets.all(16.w),
                children: [
                  if (_routine.imageUrl.isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14.r),
                      child: CachedNetworkImage(
                        imageUrl: _routine.imageUrl,
                        height: 200.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  14.szH,
                  if (_routine.description.isNotEmpty) ...[
                    Text(
                      _routine.description,
                      style: getTextStyle().s13.w400.textSecondaryColor,
                    ),
                    14.szH,
                  ],
                  if (_routine.benefits.isNotEmpty) ...[
                    Text(
                      LocaleKeys.routineBenefitsLabel,
                      style: getTextStyle().s14.w700.textPrimaryColor,
                    ),
                    8.szH,
                    ..._routine.benefits.map(
                      (b) => Padding(
                        padding: EdgeInsets.only(bottom: 6.h),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.check_circle_outline_rounded,
                              size: 16.sp,
                              color: AppColors.berryColor,
                            ),
                            8.szW,
                            Expanded(
                              child: Text(
                                b,
                                style: getTextStyle().s12.w400.textPrimaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    14.szH,
                  ],
                  if (_isLoading)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      child: AppShimmer.listCards(),
                    )
                  else if (_error != null && _routine.steps.isEmpty)
                    Text(
                      _error!,
                      style: getTextStyle().s12.w500.textSecondaryColor,
                    )
                  else if (_routine.steps.isNotEmpty) ...[
                    Text(
                      LocaleKeys.routineStepsLabel,
                      style: getTextStyle().s14.w700.textPrimaryColor,
                    ),
                    10.szH,
                    ..._routine.steps.map(_buildStepCard),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStepCard(PresetRoutineStepEntity step) {
    final product = step.product;
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceWarmColor.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.borderColor.withValues(alpha: 0.6),
          width: 1.w,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (product != null && product.imageUrl.isNotEmpty) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: CachedNetworkImage(
                imageUrl: product.imageUrl,
                width: 58.w,
                height: 58.w,
                fit: BoxFit.cover,
              ),
            ),
            10.szW,
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${step.order}. ${step.stepName}',
                  style: getTextStyle().s12.w700.berryColor,
                ),
                if (product != null) ...[
                  4.szH,
                  Text(
                    product.name,
                    style: getTextStyle().s13.w600.textPrimaryColor,
                  ),
                ],
                if (step.useTime.isNotEmpty) ...[
                  4.szH,
                  Text(
                    step.useTime,
                    style: getTextStyle().s11.w500.textSecondaryColor,
                  ),
                ],
                if (step.application.isNotEmpty) ...[
                  4.szH,
                  Text(
                    step.application,
                    style: getTextStyle().s11.w400.textSecondaryColor,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
  SizedBox get szW => SizedBox(width: toDouble().w);
}
