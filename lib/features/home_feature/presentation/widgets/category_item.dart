import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';

class CategoryItem extends StatelessWidget {
  var catModel;

  CategoryItem({super.key, required this.catModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100.w,
          height: 100.h,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(catModel.image ?? ""),
              fit: BoxFit.cover,
            ),
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          catModel.name ?? "",
          style: TextStylesManager.bodyMedium.copyWith(
            fontWeight: FontWeight.w400,
            color: ColorManager.text_color,
          ),
        ),
      ],
    );
  }
}
