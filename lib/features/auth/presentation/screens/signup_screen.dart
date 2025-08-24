import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/errors/validator_manager.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/core/reusable_func/reusable_func.dart';
import 'package:souq_mart/core/routes_manager/routes.dart';
import 'package:souq_mart/custom_app_widgets/custom_elevated_btn.dart';
import 'package:souq_mart/custom_app_widgets/custom_text.dart';
import 'package:souq_mart/di.dart';
import 'package:souq_mart/features/auth/data/models/signup_request_model.dart';
import 'package:souq_mart/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:souq_mart/features/auth/presentation/widgets/text_ff_widget.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController phoneController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController rePasswordController = TextEditingController();
    TextEditingController addressController = TextEditingController();

    final _formKey = GlobalKey<FormState>();

    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.signupRequestState == RequestState.loading) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Center(
                  child: CircularProgressIndicator(
                    color: ColorManager.main_color,
                  ),
                ),
                backgroundColor: Colors.transparent,
              ),
            );
          } else if (state.signupRequestState == RequestState.success) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.homeRoute,
              (route) => false,
            );
          } else if (state.signupRequestState == RequestState.error) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text("Error"),
                content: Text(
                  state.failures?.message ?? "Something went wrong!",
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    child: Text("Ok"),
                  ),
                ],
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: Padding(
              padding: EdgeInsets.only(top: 32.h, left: 16.w, right: 16.w),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            ImageAssets.splash_logo,
                            width: 200.w,
                            height: 200.h,
                            fit: BoxFit.fill,
                          ),
                        ],
                      ),
                      SizedBox(height: 32.h),
                      CustomText(
                        text: "Full Name",
                        style: TextStylesManager.titleSmall,
                      ),
                      SizedBox(height: 18.h),
                      TextFfWidget(
                        hint: "Enter your full name",
                        isPass: false,
                        controller: nameController,
                        validator: ValidatorManager.validateName,
                      ),
                      SizedBox(height: 24.h),
                      CustomText(
                        text: "Mobile Number",
                        style: TextStylesManager.titleSmall,
                      ),
                      SizedBox(height: 18.h),
                      TextFfWidget(
                        hint: "Enter your mobile no.",
                        isPass: false,
                        controller: phoneController,
                        validator: ValidatorManager.validateEgyptianPhone,
                      ),
                      SizedBox(height: 24.h),
                      CustomText(
                        text: "E-mail address",
                        style: TextStylesManager.titleSmall,
                      ),
                      SizedBox(height: 18.h),
                      TextFfWidget(
                        hint: "Enter your email address",
                        isPass: false,
                        controller: emailController,
                        validator: ValidatorManager.validateEmail,
                      ),
                      SizedBox(height: 24.h),
                      CustomText(
                        text: "Address",
                        style: TextStylesManager.titleSmall,
                      ),
                      SizedBox(height: 18.h),
                      TextFfWidget(
                        hint: "Enter your address",
                        isPass: false,
                        controller: addressController,
                        validator: ValidatorManager.validateName,
                      ),
                      SizedBox(height: 24.h),
                      CustomText(
                        text: "Password",
                        style: TextStylesManager.titleSmall,
                      ),
                      SizedBox(height: 18.h),
                      TextFfWidget(
                        hint: "Enter your password",
                        isPass: true,
                        controller: passwordController,
                        validator: ValidatorManager.validatePassword,
                      ),
                      SizedBox(height: 24.h),
                      CustomText(
                        text: "Re-Password",
                        style: TextStylesManager.titleSmall,
                      ),
                      SizedBox(height: 18.h),
                      TextFfWidget(
                        hint: "confirm your password",
                        isPass: true,
                        controller: rePasswordController,
                        validator: (value) {
                          if (rePasswordController.text ==
                              passwordController.text)
                            return null;
                          else
                            return "Password must be matched";
                        },
                      ),
                      SizedBox(height: 24.h),
                      CustomElevatedBtn(
                        text: "Sign up",
                        onClick: () {
                          if (_formKey.currentState!.validate()) {
                            BlocProvider.of<AuthBloc>(context).add(
                              SignupEvent(
                                SignupRequestModel(
                                  name: nameController.text,
                                  email: emailController.text,
                                  phone: phoneController.text,
                                  password: passwordController.text,
                                  rePassword: rePasswordController.text,
                                ),
                                addressController.text,
                              ),
                            );
                          } else {
                            ReusableFunc.showSnackBar(
                              context: context,
                              message: "Enter required fields!",
                            );
                          }
                        },
                      ),
                      SizedBox(height: 24.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: "Already have an account? ",
                            style: TextStylesManager.titleSmall,
                          ),
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: CustomText(
                              text: "Login",
                              style: TextStylesManager.titleSmall,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 88.h),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
