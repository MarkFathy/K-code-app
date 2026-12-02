import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/data/models/skin_type_model.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/widgets/buttons/loading_button.dart';
import 'package:k_code/src/core/widgets/custom_messages.dart';
import 'package:k_code/src/core/widgets/text_fields/default_text_field.dart';

class ProfileEditSheet extends StatefulWidget {
  final UserEntity user;
  final List<SkinTypeModel> skinTypes;
  final Future<bool> Function({
    required String name,
    required String phone,
    String? birthDate,
    String? quote,
    int? skinTypeId,
    String? currentPassword,
  }) onSave;

  const ProfileEditSheet({
    super.key,
    required this.user,
    this.skinTypes = const [],
    required this.onSave,
  });

  static void show(
    BuildContext context, {
    required UserEntity user,
    List<SkinTypeModel> skinTypes = const [],
    required Future<bool> Function({
      required String name,
      required String phone,
      String? birthDate,
      String? quote,
      int? skinTypeId,
      String? currentPassword,
    }) onSave,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ProfileEditSheet(
        user: user,
        skinTypes: skinTypes,
        onSave: onSave,
      ),
    );
  }

  @override
  State<ProfileEditSheet> createState() => _ProfileEditSheetState();
}

class _ProfileEditSheetState extends State<ProfileEditSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _quoteController;
  late final TextEditingController _currentPasswordController;
  String? _birthDate;
  int? _selectedSkinTypeId;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _phoneController = TextEditingController(text: widget.user.phone ?? '');
    _quoteController = TextEditingController(text: widget.user.quote ?? '');
    _currentPasswordController = TextEditingController();
    _birthDate = widget.user.birthDate;
    _selectedSkinTypeId = widget.user.skinTypeId;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _quoteController.dispose();
    _currentPasswordController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1950),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.berryColor,
              onPrimary: AppColors.whiteColor,
              onSurface: AppColors.primaryColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _birthDate =
            '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      });
    }
  }

  Future<void> _handleSave() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      MessageUtils.showSnackBar('الرجاء إدخال الاسم');
      return;
    }

    final success = await widget.onSave(
      name: name,
      phone: _phoneController.text.trim(),
      birthDate: _birthDate,
      quote: _quoteController.text.trim(),
      skinTypeId: _selectedSkinTypeId,
      currentPassword: _currentPasswordController.text.trim().isNotEmpty
          ? _currentPasswordController.text.trim()
          : null,
    );

    if (mounted && success) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 20.h,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20.h,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  'تعديل البيانات الشخصية',
                  style: getTextStyle().s16.w700.textPrimaryColor,
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close_rounded,
                      color: AppColors.textSecondaryColor, size: 20.sp),
                ),
              ],
            ),
            16.szH,

            // Name Field
            Text('الاسم الكامل',
                style: getTextStyle().s12.w600.textPrimaryColor),
            6.szH,
            DefaultTextField(
              controller: _nameController,
              hint: 'أدخلي اسمك الكامل',
            ),
            12.szH,

            // Phone Field
            Text('رقم الهاتف',
                style: getTextStyle().s12.w600.textPrimaryColor),
            6.szH,
            DefaultTextField(
              controller: _phoneController,
              hint: '+968 91234567',
              inputType: TextInputType.phone,
            ),
            12.szH,

            // Birth Date Selector
            Text('تاريخ الميلاد',
                style: getTextStyle().s12.w600.textPrimaryColor),
            6.szH,
            InkWell(
              onTap: _selectDate,
              borderRadius: BorderRadius.circular(12.r),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: AppColors.surfaceColor,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _birthDate ?? 'اختاري تاريخ الميلاد',
                      style: getTextStyle().s12.w400.copyWith(
                            color: _birthDate != null
                                ? AppColors.textPrimaryColor
                                : AppColors.textSecondaryColor,
                          ),
                    ),
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16.sp,
                      color: AppColors.berryColor,
                    ),
                  ],
                ),
              ),
            ),
            12.szH,

            // Skin Type Selection from API
            if (widget.skinTypes.isNotEmpty) ...[
              Text('نوع البشرة المعتمد',
                  style: getTextStyle().s12.w600.textPrimaryColor),
              6.szH,
              Wrap(
                spacing: 8.w,
                runSpacing: 6.h,
                children: widget.skinTypes.map((st) {
                  final isSelected = _selectedSkinTypeId == st.id;
                  return ChoiceChip(
                    label: Text(st.name),
                    selected: isSelected,
                    selectedColor: AppColors.berryColor,
                    backgroundColor: AppColors.surfaceColor,
                    labelStyle: TextStyle(
                      fontSize: 11.sp,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w400,
                      color: isSelected
                          ? AppColors.whiteColor
                          : AppColors.textPrimaryColor,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.berryColor
                            : AppColors.borderColor,
                      ),
                    ),
                    onSelected: (val) {
                      setState(() {
                        _selectedSkinTypeId = val ? st.id : null;
                      });
                    },
                  );
                }).toList(),
              ),
              12.szH,
            ],

            // Beauty Motto / Quote
            Text('مقولة العناية اليومية (Motto)',
                style: getTextStyle().s12.w600.textPrimaryColor),
            6.szH,
            DefaultTextField(
              controller: _quoteController,
              hint: 'Glowing skin starts with consistency.',
            ),
            12.szH,

            // Current Password confirmation
            Text('كلمة المرور الحالية (لتأكيد الهوية)',
                style: getTextStyle().s12.w600.textPrimaryColor),
            4.szH,
            DefaultTextField(
              controller: _currentPasswordController,
              hint: 'أدخلي كلمة المرور لتأكيد التعديل',
              isPassword: _obscurePassword,
              secure: _obscurePassword,
            ),
            18.szH,

            // Save Button
            LoadingButton(
              title: 'حفظ التغييرات',
              onTap: () async => await _handleSave(),
            ),
          ],
        ),
      ),
    );
  }
}
