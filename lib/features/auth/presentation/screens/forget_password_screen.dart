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
import 'package:souq_mart/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:souq_mart/features/auth/presentation/widgets/text_ff_widget.dart';

class ForgetPasswordScreen extends StatelessWidget {

  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();

    final _formKey = GlobalKey<FormState>();

    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.forgetPassRequestState == RequestState.loading) {
            showDialog(
              context: context,
              builder: (context) =>
                  AlertDialog(
                    title: Center(child: CircularProgressIndicator(color: ColorManager.main_color)),
                    backgroundColor: Colors.transparent,
                  ),
            );
          } else if (state.forgetPassRequestState == RequestState.success) {
            Navigator.pushNamed(
              context,
              Routes.resetCodeRoute,
            );
            print(emailController.text);
          } else if (state.forgetPassRequestState == RequestState.error) {
            showDialog(
              context: context,
              builder: (context) =>
                  AlertDialog(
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
                            ImageAssets.forget_pass,
                            width: 200.w,
                            height: 200.h,
                            fit: BoxFit.fill,
                          ),
                        ],
                      ),
                      SizedBox(height: 32.h),
                      CustomText(
                        text: "Forget Password?",
                        style: TextStylesManager.titleLarge,
                      ),
                      CustomText(
                        text: "Please enter e-mail to reset password",
                        style: TextStylesManager.bodyLarge,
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
                      CustomElevatedBtn(
                        text: "Send Code",
                        onClick: () {
                          if(_formKey.currentState!.validate()){
                            BlocProvider.of<AuthBloc>(context).add(
                              ForgetPasswordEvent(
                                email: emailController.text,
                              ),
                            );
                          }else{
                            ReusableFunc.showSnackBar(context: context, message: "Email is required!");
                          }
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
