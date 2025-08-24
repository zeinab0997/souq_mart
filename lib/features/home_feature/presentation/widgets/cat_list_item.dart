import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/features/home_feature/presentation/bloc/home_bloc.dart';

import '../../data/models/categories_model.dart';

class CatListItem extends StatelessWidget {
  Data? catModel;
  int catIndex;

  CatListItem({super.key, required this.catModel, required this.catIndex});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Container(
          height: 82.h,
          width: 137.w,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            color: catIndex == state.catListIndex
                ? Colors.white
                : ColorManager.lightBlueColor,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              catModel?.name ?? "",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStylesManager.bodyMedium,
            ),
          ),
        );
      },
    );
  }
}
