import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/features/home_feature/presentation/bloc/home_bloc.dart';
import 'package:souq_mart/features/home_feature/presentation/widgets/brand_item.dart';
import 'package:souq_mart/features/home_feature/presentation/widgets/category_item.dart';

class HomeTab extends StatefulWidget {
  HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int currentIndex = 0;

  List<String> imagesPath = [
    ImageAssets.slide1,
    ImageAssets.slide2,
    ImageAssets.slide3
  ];
  List<String> discount = ["25", "30", "30"];
  List<String> title = [
    "For all Headphones & AirPods",
    "For all Makeup & Skincare",
    "For Laptops & Mobiles",
  ];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              Stack(
                children: [
                  CarouselSlider(
                    items: imagesPath.map((path) {
                      return SizedBox(
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15.r),
                          child: Image.asset(path, fit: BoxFit.cover),
                        ),
                      );
                    }).toList(),
                    options: CarouselOptions(
                      height: 200.h,
                      aspectRatio: 16 / 9,
                      viewportFraction: 1,
                      initialPage: 0,
                      enableInfiniteScroll: true,
                      reverse: false,
                      enlargeCenterPage: true,
                      enlargeFactor: 0.2,
                      scrollDirection: Axis.horizontal,
                      onPageChanged: (index, reason) {
                        setState(() {
                          currentIndex = index;
                        });
                      },
                    ),
                  ),
                  Positioned(
                    bottom: 20.h,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: imagesPath.asMap().entries.map((e) {
                        int index = e.key;
                        return Container(
                          width: 10.w,
                          height: 10.h,
                          margin: EdgeInsets.symmetric(horizontal: 4.w),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentIndex == index
                                ? ColorManager.main_color
                                : Colors.white,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(left: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Categories", style: TextStylesManager.titleSmall),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'view all',
                        style: TextStylesManager.bodySmall.copyWith(
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              (state.categoriesModel != null)
                  ? Container(
                      height: 288.h,
                      margin: EdgeInsets.only(left: 16.w),
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                            ),
                        scrollDirection: Axis.horizontal,
                        itemCount: state.categoriesModel?.data?.length,
                        itemBuilder: (context, index) {
                          return CategoryItem(
                            catModel: state.categoriesModel?.data?[index] ?? [],
                          );
                        },
                      ),
                    )
                  : SizedBox(
                      height: 280.h,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
              Padding(
                padding: EdgeInsets.only(left: 16.w),
                child: Text(
                  'Brands',
                  style: TextStylesManager.titleSmall.copyWith(
                    color: ColorManager.text_color,
                  ),
                ),
              ),
              state.brandsModel != null
                  ? Container(
                      margin: EdgeInsets.only(
                        left: 16.w,
                        top: 16.h,
                        bottom: 16.h,
                      ),
                      height: 122.h,
                      child: ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(width: 16.w),
                        scrollDirection: Axis.horizontal,
                        itemCount: state.brandsModel!.data!.length,
                        itemBuilder: (context, index) {
                          return BrandItem(
                            brandModel: state.brandsModel!.data![index],
                          );
                        },
                      ),
                    )
                  : const Center(child: CircularProgressIndicator()),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
