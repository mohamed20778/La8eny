import 'package:flutter/material.dart' ;
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/app_colors.dart' show AppColors;


class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 317.w,
      height: 26.h,
      margin:  EdgeInsets.symmetric(horizontal: 29.h),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              color: Colors.grey.shade300,
            ),
          ),
           Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'OR',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.greyColor),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              color:AppColors.greyColor.withOpacity(0.3),
            ),
          ),
        ],
      ),
    );
  }
}