import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';

class TextFfWidget extends StatefulWidget {
  String hint;
  bool isPass;
  TextEditingController controller;
  String? Function(String?)? validator;

  TextFfWidget({
    super.key,
    required this.isPass,
    required this.hint,
    required this.controller,
    this.validator,
  });

  @override
  State<TextFfWidget> createState() => _TextFfWidgetState();
}

class _TextFfWidgetState extends State<TextFfWidget> {
  bool isHidden = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStylesManager.titleSmall.copyWith(fontWeight: FontWeight.w300),
      obscureText: widget.isPass? isHidden: false,
      validator: widget.validator,
      controller: widget.controller,
      cursorColor: ColorManager.main_color,
      decoration: InputDecoration(
        hintStyle: TextStylesManager.titleSmall.copyWith(
          color: Colors.black54,
          fontWeight: FontWeight.w300,
        ),
        hintText: widget.hint,
        suffixIcon: widget.isPass
            ? GestureDetector(
                onTap: () {
                  setState(() {
                    isHidden = !isHidden;
                  });
                },
                child: Icon(
                  isHidden
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: Colors.grey,
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: ColorManager.main_color),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: ColorManager.main_color),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
