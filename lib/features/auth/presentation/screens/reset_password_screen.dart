import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/errors/validator_manager.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/core/routes_manager/routes.dart';
import 'package:souq_mart/custom_app_widgets/custom_elevated_btn.dart';
import 'package:souq_mart/custom_app_widgets/custom_text.dart';
import 'package:souq_mart/di.dart';
import 'package:souq_mart/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:souq_mart/features/auth/presentation/widgets/text_ff_widget.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController newPassController = TextEditingController();
    TextEditingController reNewPassController = TextEditingController();

    final _formKey = GlobalKey<FormState>();
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.resetPassRequestState == RequestState.loading) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Center(child: CircularProgressIndicator(color: ColorManager.main_color)),
                backgroundColor: Colors.transparent,
              ),
            );
          } else if (state.resetPassRequestState == RequestState.success) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.loginRoute,
              (route) => false,
            );
          } else if (state.resetPassRequestState == RequestState.error) {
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
              padding: EdgeInsets.only(top: 48.h, left: 16.w, right: 16.w),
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
                            ImageAssets.new_pass,
                            width: 200.w,
                            height: 200.h,
                            fit: BoxFit.fill,
                          ),
                        ],
                      ),
                      SizedBox(height: 32.h),
                      CustomText(
                        text: "Enter your email and new password!",
                        style: TextStylesManager.titleLarge,
                        maxLines: 2,
                      ),
                      SizedBox(height: 24.h),
                      CustomText(
                        text: "E-mail",
                        style: TextStylesManager.titleSmall,
                      ),
                      SizedBox(height: 18.h),
                      TextFfWidget(
                        hint: "Enter your e-mail",
                        isPass: false,
                        controller: emailController,
                        validator: ValidatorManager.validateEmail,
                      ),
                      SizedBox(height: 24.h),
                      CustomText(
                        text: "New Password",
                        style: TextStylesManager.titleSmall,
                      ),
                      SizedBox(height: 18.h),
                      TextFfWidget(
                        hint: "Enter new password",
                        isPass: true,
                        controller: newPassController,
                        validator: ValidatorManager.validatePassword,
                      ),

                      SizedBox(height: 24.h),
                      CustomText(
                        text: "Confirm New Password",
                        style: TextStylesManager.titleSmall,
                      ),
                      SizedBox(height: 18.h),
                      TextFfWidget(
                        hint: "Re-Enter new password",
                        isPass: true,
                        controller: reNewPassController,
                        validator: (value) {
                          if (reNewPassController.text ==
                              newPassController.text)
                            return null;
                          else
                            return "Password must be matched";
                        },
                      ),

                      SizedBox(height: 24.h),
                      CustomElevatedBtn(
                        text: "Reset Password",
                        onClick: () {
                          BlocProvider.of<AuthBloc>(context).add(
                            ResetPassEvent(
                              email: emailController.text,
                              newPass: newPassController.text,
                            ),
                          );
                        },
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
