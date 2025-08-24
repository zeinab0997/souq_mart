import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/cache/shared_pereference.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/routes_manager/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    //final userProvider = Provider.of<UserProvider>(context, listen: false);
    Timer(Duration(seconds: 3), () {
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: SystemUiOverlay.values,
      );


      SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
          overlays: SystemUiOverlay.values);

      Navigator.pushReplacementNamed(
        context,
        CacheHelper.isLoginToken()? Routes.homeRoute: Routes.loginRoute,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(left: 16, right: 16, bottom: 64),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(child: Image.asset(ImageAssets.splash_logo, height: 250.h,)),
            SizedBox(
              width: 48,
              height: 48,
              child: CircularProgressIndicator(
                color: ColorManager.main_color,
                strokeWidth: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
