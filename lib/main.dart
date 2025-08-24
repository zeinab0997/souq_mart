import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:souq_mart/core/cache/shared_pereference.dart';
import 'package:souq_mart/core/routes_manager/routes.dart';
import 'package:souq_mart/core/routes_manager/routes_generator.dart';
import 'package:souq_mart/core/stripe_payment/stripe_keys.dart';

import 'di.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  //Stripe.publishableKey = ApiKeys.publishableKey!;
  await CacheHelper.init();
  configureDependencies();
  runApp(const SouqMart());
}

class SouqMart extends StatelessWidget {
  const SouqMart({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: child,
        onGenerateRoute: RoutesGenerator.getRoute,
        initialRoute: Routes.splashRoute,
      ),
    );
  }
}
