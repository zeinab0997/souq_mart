import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/cache/shared_pereference.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/core/routes_manager/routes.dart';
import 'package:souq_mart/di.dart';
import 'package:souq_mart/features/home_feature/presentation/bloc/home_bloc.dart';
import 'package:souq_mart/features/home_feature/presentation/pages/tabs/categories_tab.dart';
import 'package:souq_mart/features/home_feature/presentation/pages/tabs/favorites_tab.dart';
import 'package:souq_mart/features/home_feature/presentation/pages/tabs/home_tab.dart';
import 'package:souq_mart/features/home_feature/presentation/pages/tabs/products_tab.dart';
import 'package:souq_mart/features/home_feature/presentation/pages/tabs/profile_tab.dart';
import 'package:souq_mart/features/home_feature/presentation/widgets/bottom_nav_bar_item.dart';
import 'package:souq_mart/features/home_feature/presentation/widgets/custom_bottom_nav_bar_widget.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeBloc>()
        ..add( GetBrandsEvent())
        ..add(GetCategoriesEvent())
        ..add(GetProductsEvent())
        ..add(GetCartEvent())
        ..add(GetWishListEvent()),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return SafeArea(
            child: Scaffold(
                bottomNavigationBar:CustomBottomNavBarWidget(onTap: (value) {
                BlocProvider.of<HomeBloc>(
                context,
                ).add(ChangeNavBarEvent(value));
                }, currentIndex: state.currentIndex),
                body: Padding(
                  padding:
                      EdgeInsets.only(top: 16.h, left: 16.w, right: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        ImageAssets.logo,
                        width: 32.w,
                        height: 32.h,
                      ),
                      state.currentIndex != 3
                          ? Row(
                              children: [
                                Expanded(
                                    child: TextFormField(
                                        style:TextStylesManager.bodyLarge.copyWith(fontWeight: FontWeight.w400, color: ColorManager.text_color),
                                        decoration: InputDecoration(
                                            contentPadding: EdgeInsets.symmetric(
                                                vertical: 5.h),
                                            border: OutlineInputBorder(
                                                borderSide: const BorderSide(
                                                  width: 1,
                                                  color: ColorManager.main_color,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(25.r)),
                                            focusedBorder: OutlineInputBorder(
                                                borderSide: const BorderSide(
                                                  width: 1,
                                                  color: ColorManager.main_color,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(25.r)),
                                            prefixIcon: const Icon(
                                              Icons.search,
                                              color: ColorManager.main_color,
                                            ),
                                            hintText: "what do you search for?",
                                            hintStyle:
                                                TextStylesManager.bodyMedium))),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Badge(
                                    alignment: Alignment.topCenter,
                                    label: Text(state.cartListLength! <= 9
                                        ? state.cartListLength.toString()
                                        : "+9"),
                                    child: IconButton(
                                        onPressed: () {
                                          Navigator.pushNamed(
                                              context, Routes.cartRoute);
                                        },
                                        icon: Image.asset(
                                          IconAssets.ic_cart,
                                          width: 35.w,
                                          height: 35.h,
                                        )),
                                  ),
                                ),
                                SizedBox(
                                  height: 16.h,
                                ),
                              ],
                            )
                          : Container(),
                      Expanded(child: tabs[state.currentIndex])
                    ],
                  ),
                )),
          );
        },
      ),
    );
  }

  List<Widget> tabs = [
    HomeTab(),
    CategoriesTab(),
    FavoritesTab(),
    ProfileTab(),
    ProductsTab()
  ];
}
