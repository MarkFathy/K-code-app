import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/home/domain/entities/preset_routine_entity.dart';
import 'package:k_code/features/home/presentation/widgets/routine_detail_sheet.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomeRoutinesSection extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<PresetRoutineEntity> routines;
  final bool isMenSection;
  final int initialVisibleCount;

  const HomeRoutinesSection({
    super.key,
    required this.title,
    required this.subtitle,
    required this.routines,
    this.isMenSection = false,
    this.initialVisibleCount = 3,
  });

  @override
  State<HomeRoutinesSection> createState() => _HomeRoutinesSectionState();
}

class _HomeRoutinesSectionState extends State<HomeRoutinesSection> {
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    if (widget.routines.isEmpty) return const SizedBox.shrink();

    final hasMore = widget.routines.length > widget.initialVisibleCount;
    final visibleRoutines = (_showAll || !hasMore)
        ? widget.routines
        : widget.routines.take(widget.initialVisibleCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildHeader(),
        14.szH,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              ...visibleRoutines.map(
                (routine) => Padding(
                  padding: EdgeInsets.only(bottom: 14.h),
                  child: _buildRoutineCard(context, routine),
                ),
              ),
              if (hasMore) ...[
                6.szH,
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => _showAll = !_showAll),
                    icon: Text(
                      _showAll
                          ? LocaleKeys.seeLess
                          : LocaleKeys.homeBrowseAllRoutines,
                      style: getTextStyle().whiteColor.s13.w700,
                    ),
                    label: Icon(
                      _showAll
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.chevron_right_rounded,
                      size: 18.sp,
                      color: AppColors.whiteColor,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.berryColor,
                      foregroundColor: AppColors.whiteColor,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(
                        horizontal: 22.w,
                        vertical: 12.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3.5.w,
                height: 22.h,
                decoration: BoxDecoration(
                  color: AppColors.berryColor,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              8.szW,
              Expanded(
                child: Text(
                  widget.title,
                  style: getTextStyle().s18.w700.textPrimaryColor,
                ),
              ),
            ],
          ),
          6.szH,
          Text(
            widget.subtitle,
            style: getTextStyle().s12.w400.textSecondaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildRoutineCard(BuildContext context, PresetRoutineEntity routine) {
    final skinText =
        routine.audience.isNotEmpty ? routine.audience : routine.skinType;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColors.borderColor.withValues(alpha: 0.65),
          width: 1.w,
        ),
      ),
      padding: EdgeInsets.all(14.w),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    routine.title,
                    style: getTextStyle().s14.w700.textPrimaryColor,
                  ),
                  if (routine.subtitle.isNotEmpty) ...[
                    6.szH,
                    Text(
                      routine.subtitle,
                      style: getTextStyle().s12.w400.textSecondaryColor,
                    ),
                  ],
                  if (widget.isMenSection) ...[
                    if (routine.amTiming.isNotEmpty) ...[
                      8.szH,
                      _buildLabeledLine(
                        LocaleKeys.homeMorningLabel,
                        routine.amTiming,
                      ),
                    ],
                    if (routine.pmTiming.isNotEmpty) ...[
                      4.szH,
                      _buildLabeledLine(
                        LocaleKeys.homeEveningLabel,
                        routine.pmTiming,
                      ),
                    ],
                    if (routine.skinType.isNotEmpty) ...[
                      6.szH,
                      _buildLabeledLine(
                        LocaleKeys.homeSkinTypesLabel,
                        routine.skinType,
                      ),
                    ],
                    if (routine.cardNote.isNotEmpty) ...[
                      6.szH,
                      Text(
                        routine.cardNote,
                        style: getTextStyle().s11.w400.textSecondaryColor,
                      ),
                    ],
                  ] else if (skinText.isNotEmpty) ...[
                    8.szH,
                    _buildLabeledLine(LocaleKeys.homeSkinTypesLabel, skinText),
                  ],
                  const Spacer(),
                  12.szH,
                  SizedBox(
                    width: double.infinity,
                    height: 40.h,
                    child: ElevatedButton(
                      onPressed: () => RoutineDetailSheet.show(
                        context,
                        routine: routine,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: AppColors.whiteColor,
                        elevation: 0,
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.homeExploreRoutine,
                            style: getTextStyle().whiteColor.s12.w700,
                          ),
                          Icon(
                            widget.isMenSection
                                ? Icons.arrow_forward_rounded
                                : Icons.chevron_right_rounded,
                            size: 18.sp,
                            color: AppColors.whiteColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            12.szW,
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: SizedBox(
                width: 112.w,
                child: routine.imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: routine.imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (_, _) => Container(
                          color: AppColors.surfaceWarmColor,
                        ),
                        errorWidget: (_, _, _) => Container(
                          color: AppColors.surfaceWarmColor,
                        ),
                      )
                    : Container(color: AppColors.surfaceWarmColor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabeledLine(String label, String value) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: getTextStyle().s11.w700.textPrimaryColor,
          ),
          TextSpan(
            text: value,
            style: getTextStyle().s11.w400.textSecondaryColor,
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
