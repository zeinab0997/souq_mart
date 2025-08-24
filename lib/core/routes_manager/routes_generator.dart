import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:souq_mart/core/routes_manager/routes.dart';
import 'package:souq_mart/features/auth/presentation/screens/forget_password_screen.dart';
import 'package:souq_mart/features/auth/presentation/screens/login_screen.dart';
import 'package:souq_mart/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:souq_mart/features/auth/presentation/screens/signup_screen.dart';
import 'package:souq_mart/features/auth/presentation/screens/verify_reset_codes_screen.dart';
import 'package:souq_mart/features/home_feature/presentation/pages/cart_screen.dart';
import 'package:souq_mart/features/home_feature/presentation/pages/home.dart';
import 'package:souq_mart/splash_screen.dart';

class RoutesGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashRoute:
        return MaterialPageRoute(builder: (context) => SplashScreen());
      case Routes.signupRoute:
        return MaterialPageRoute(builder: (context) => SignupScreen());
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case Routes.forgetPassRoute:
        return MaterialPageRoute(builder: (context) => ForgetPasswordScreen());
      case Routes.homeRoute:
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case Routes.resetCodeRoute:
        return MaterialPageRoute(builder: (context) => VerifyResetCodesScreen(),);
      case Routes.resetPassRoute:
        return MaterialPageRoute(builder: (context) => ResetPasswordScreen());
      case Routes.cartRoute:
        return MaterialPageRoute(builder: (context) => CartScreen());
      default:
        return undefinedRoute();
    }
  }

  static Route<dynamic> undefinedRoute() {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(title: Text("No Route Found!")),
        body: Center(child: Text("No Route Found!")),
      ),
    );
  }
}
