import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:tictok_app/constants/colors.dart';

class AppTextStyles {
  static const headline = TextStyle(
    fontSize: 29,
    fontWeight: FontWeight.w800,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static const subtitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    height: 1.3,
  );

  static const body = TextStyle(
    fontSize: 17,
    height: 1.35,
  );

  static const bodySmall = TextStyle(
    fontSize: 16,
  );

  static const caption = TextStyle(
    fontSize: 15,
    height: 1.45,
    color: AppColors.hint,
  );

  static const captionSmall = TextStyle(
    fontSize: 13,
  );

  static const link = TextStyle(
    color: AppColors.linkBlue,
    decoration: TextDecoration.none,
  );
}

class TermsText extends StatelessWidget {
  const TermsText({
    super.key,
    this.textAlign = TextAlign.left,
  });

  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign,
      text: TextSpan(
        style: AppTextStyles.caption,
        children: [
          const TextSpan(text: "By signing up, you agree to our "),
          TextSpan(
            text: "Terms",
            style: AppTextStyles.link,
            recognizer: TapGestureRecognizer()..onTap = () {},
          ),
          const TextSpan(text: ",\n"),
          TextSpan(
            text: "Privacy Policy",
            style: AppTextStyles.link,
            recognizer: TapGestureRecognizer()..onTap = () {},
          ),
          const TextSpan(text: ", and "),
          TextSpan(
            text: "Cookie Use",
            style: AppTextStyles.link,
            recognizer: TapGestureRecognizer()..onTap = () {},
          ),
          const TextSpan(text: "."),
        ],
      ),
    );
  }
}

class DetailedTermsText extends StatelessWidget {
  const DetailedTermsText({
    super.key,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
  });

  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: RichText(
        text: TextSpan(
          style: AppTextStyles.caption,
          children: [
            const TextSpan(text: 'By signing up, you agree to the '),
            TextSpan(
              text: 'Terms of Service',
              style: AppTextStyles.link,
              recognizer: TapGestureRecognizer()..onTap = () {},
            ),
            const TextSpan(text: ' and '),
            TextSpan(
              text: 'Privacy Policy',
              style: AppTextStyles.link,
              recognizer: TapGestureRecognizer()..onTap = () {},
            ),
            const TextSpan(text: ', including '),
            TextSpan(
              text: 'Cookie Use',
              style: AppTextStyles.link,
              recognizer: TapGestureRecognizer()..onTap = () {},
            ),
            const TextSpan(
              text:
                  '. Twitter may use your contact information, including your email address and phone number for purposes outlined in our Privacy Policy, like keeping your account secure and personalizing our services, including ads. ',
            ),
            TextSpan(
              text: 'Learn more',
              style: AppTextStyles.link,
              recognizer: TapGestureRecognizer()..onTap = () {},
            ),
            const TextSpan(
              text:
                  '. Others will be able to find you by email or phone number, when provided, unless you choose otherwise ',
            ),
            TextSpan(
              text: 'here',
              style: AppTextStyles.link,
              recognizer: TapGestureRecognizer()..onTap = () {},
            ),
            const TextSpan(text: '.'),
          ],
        ),
      ),
    );
  }
}
