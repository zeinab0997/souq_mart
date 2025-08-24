import 'package:flutter/material.dart';
import 'package:souq_mart/core/resources/color_manager.dart';

class ReusableFunc{

  static void showSnackBar({required BuildContext context, required String message}){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, ),
        duration: Duration(seconds: 2),
        backgroundColor: ColorManager.main_color,
      ),
    );
  }

}