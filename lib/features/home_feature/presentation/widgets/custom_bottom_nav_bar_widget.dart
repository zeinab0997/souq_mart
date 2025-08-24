import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';

class CustomBottomNavBarWidget extends StatelessWidget {
  Function onTap;
  int currentIndex;

  CustomBottomNavBarWidget({
    super.key,
    required this.onTap,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16.r),
          topLeft: Radius.circular(16.r),
        ),
        color: ColorManager.main_color,
      ),
      child: SizedBox(
        child: BottomNavigationBar(
          currentIndex:
            currentIndex <= 3 ? currentIndex : 0,
          elevation: 0,
          onTap: (value) {
            onTap(value);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          showUnselectedLabels: false,
          showSelectedLabels: false,
          selectedFontSize: 0,
          unselectedFontSize: 0,
          items: [
            BottomNavigationBarItem(
              icon: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: currentIndex == 0 ? Colors.white : Colors.transparent,
                ),
                padding: EdgeInsets.all(8.r),
                child: Image.asset(
                  IconAssets.ic_home,
                  width: 24.w,
                  height: 24.h,
                  color: currentIndex == 0
                      ? ColorManager.main_color
                      : Colors.white,
                ),
              ),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: currentIndex == 1 ? Colors.white : Colors.transparent,
                ),
                padding: EdgeInsets.all(8.r),
                child: Image.asset(
                  IconAssets.ic_cat,
                  width: 24.w,
                  height: 24.h,
                  color: currentIndex == 1
                      ? ColorManager.main_color
                      : Colors.white,
                ),
              ),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: currentIndex == 2 ? Colors.white : Colors.transparent,
                ),
                padding: EdgeInsets.all(8.r),
                child: Image.asset(
                  IconAssets.ic_fav,
                  width: 24.w,
                  height: 24.h,
                  color: currentIndex == 2
                      ? ColorManager.main_color
                      : Colors.white,
                ),
              ),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: currentIndex == 3 ? Colors.white : Colors.transparent,
                ),
                padding: EdgeInsets.all(8.r),
                child: Image.asset(
                  IconAssets.ic_profile,
                  width: 24.w,
                  height: 24.h,
                  color: currentIndex == 3
                      ? ColorManager.main_color
                      : Colors.white,
                ),
              ),
              label: "",
            ),
          ],
        ),
      ),
    );
  }
}
