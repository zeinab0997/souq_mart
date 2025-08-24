import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';

class CustomElevatedBtn extends StatelessWidget {
  String text;
  Function onClick;
  CustomElevatedBtn({super.key, required this.text, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              onClick();
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.main_color,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r)
                )
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
              child: Text(
                text,
                style: TextStylesManager.titleMedium,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
