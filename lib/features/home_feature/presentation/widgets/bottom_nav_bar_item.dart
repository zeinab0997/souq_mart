import 'package:flutter/material.dart';
import 'package:souq_mart/core/resources/color_manager.dart';

BottomNavigationBarItem BottomNavBarItem(
    {required int index,
    required int currentIndex,
    required String imagePath}) {
  return BottomNavigationBarItem(
    icon: Container(
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: currentIndex == index
                ? Colors.white
                : Colors.transparent),
        padding: const EdgeInsets.all(8),
        child: Image.asset(
          imagePath,
          color: currentIndex == index
              ? ColorManager.main_color
              : Colors.white,
        )),
    label: "",
  );
}
