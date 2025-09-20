import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:la8eny/core/common_widgets/custom_button.dart';
import 'package:la8eny/core/common_widgets/custom_form_field.dart';

import '../../../../../core/constants/app_colors.dart' show AppColors;

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final TextEditingController nameController = TextEditingController();
    // final TextEditingController emailController = TextEditingController();
    // final TextEditingController passwordController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {},
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              Text(
                "sign_up_with_Email".tr(),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 28.h),
              Text(
                "Get_chatting_with_friends".tr(),
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(color: AppColors.greyColor),
                textAlign: TextAlign.center,
              ),
               SizedBox(height: 16.h),
              CustomTextField(
                label: "name".tr(),
                controller: TextEditingController(),
              ),
              SizedBox(height: 16.h),

              CustomTextField(
                label: "email".tr(),
                controller: TextEditingController(),
              ),
              SizedBox(height: 16.h),

              CustomTextField(
                label: "password".tr(),
                controller: TextEditingController(),
              ),
              SizedBox(height: 101.h),
              CustomButton(
                text: "create_account".tr(),
                onPressed: () {},
                radius: 21.r,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.whiteColor),
              )

            ],
          ),
        ),
      ),
    );
  }
}
