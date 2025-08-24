import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';

class EditProfileField extends StatefulWidget {
  String label;
  String hint;
  TextInputType type;
  bool isObs;
  TextEditingController controller;

  EditProfileField({
    super.key,
    required this.label,
    required this.hint,
    required this.type,
    required this.isObs,
    required this.controller,
  });

  @override
  State<EditProfileField> createState() => _EditProfileFieldState();
}

class _EditProfileFieldState extends State<EditProfileField> {
  bool hide = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStylesManager.titleSmall.copyWith(
            color: ColorManager.text_color,
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 54.h,
          child: Center(
            child: TextFormField(
              controller: widget.controller,
              keyboardType: widget.type,
              obscureText: widget.isObs ? hide : false,
              obscuringCharacter: '*',
              style: TextStylesManager.titleSmall.copyWith(color: Colors.black),
              maxLines: 1,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: widget.hint,
                hintStyle: TextStylesManager.titleSmall.copyWith(
                  color: Colors.black.withOpacity(0.7),
                ),
                suffixIcon: IconButton(
                  icon: Image.asset(IconAssets.ic_edit),
                  onPressed: widget.isObs
                      ? () {
                          hide = !hide;
                          setState(() {});
                        }
                      : null,
                ),
                //suffixIcon: Image.asset(AppImages.ic_edit),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.r),
                  borderSide: const BorderSide(
                    color: ColorManager.main_color,
                    width: 1,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.r),
                  borderSide: BorderSide(
                    color: ColorManager.main_color.withOpacity(0.3),
                    width: 0,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.r),
                  borderSide: const BorderSide(color: Colors.red, width: 1),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.r),
                  borderSide: const BorderSide(color: Colors.red, width: 1),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
