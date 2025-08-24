import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/cache/shared_pereference.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/features/home_feature/presentation/bloc/home_bloc.dart';
import 'package:souq_mart/features/home_feature/presentation/widgets/edit_profile_field.dart';

class ProfileTab extends StatefulWidget {
  ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passController = TextEditingController();

  TextEditingController phoneController = TextEditingController();

  TextEditingController addressController = TextEditingController();

  @override
  void initState() {
    nameController.text = CacheHelper.getString("user_name") ?? "";
    emailController.text = CacheHelper.getString("email") ?? "";
    passController.text = CacheHelper.getString("pass") ?? "";
    phoneController.text = CacheHelper.getString("phone") ?? "";
    addressController.text = CacheHelper.getString("address") ?? "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        return SingleChildScrollView(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome, ${nameController.text}",
                  style: TextStylesManager.titleSmall.copyWith(
                    color: ColorManager.text_color,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  emailController.text,
                  style: TextStylesManager.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                    color: ColorManager.text_color.withOpacity(0.6),
                  ),
                ),
                SizedBox(height: 40.h),
                EditProfileField(
                  label: "Your full name",
                  hint: "hint",
                  type: TextInputType.name,
                  isObs: false,
                  controller: nameController,
                ),
                SizedBox(height: 24.h),
                EditProfileField(
                  label: "Your E-mail",
                  hint: "hint",
                  type: TextInputType.emailAddress,
                  isObs: false,
                  controller: emailController,
                ),
                SizedBox(height: 24.h),
                EditProfileField(
                  label: "Your password",
                  hint: "paasss",
                  type: TextInputType.visiblePassword,
                  isObs: true,
                  controller: passController,
                ),
                SizedBox(height: 24.h),
                EditProfileField(
                  label: "Your mobile number",
                  hint: "hint",
                  type: TextInputType.phone,
                  isObs: false,
                  controller: phoneController,
                ),
                SizedBox(height: 24.h),
                EditProfileField(
                  label: "Your Address",
                  hint: "hint",
                  type: TextInputType.text,
                  isObs: false,
                  controller: addressController,
                ),
                SizedBox(height: 24.h),
                SizedBox(
                  width: double.infinity,
                  height: 56.h,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorManager.main_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                    ),
                    child: Text("Update", style: TextStylesManager.titleMedium),
                  ),
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
