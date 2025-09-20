import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:la8eny/gen/assets.gen.dart';

class SocialLoginWidget extends StatelessWidget {
  const SocialLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialButton(MyAssets.images.svg.facebook.path, 'Facebook'),
        const SizedBox(width: 16),
        _buildSocialButton('assets/images/google.png', 'Google'),
        const SizedBox(width: 16),
        _buildSocialButton('assets/images/twitter.png', 'Twitter'),
      ],
    );
  }

  Widget _buildSocialButton(String imagePath, String platform) {
    return GestureDetector(
      onTap: () {
        // Handle social login
        print('Login with $platform');
      },
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: Center(
          child: SvgPicture.asset(
           imagePath,
            width: 24,
            height: 24,
          ),
        ),
      ),
    );
  }
}