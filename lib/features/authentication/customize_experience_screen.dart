import 'package:flutter/gestures.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:tictok_app/constants/colors.dart';
import 'package:tictok_app/constants/gaps.dart';
import 'package:tictok_app/features/authentication/create_account_screen_part2.dart';
import 'package:tictok_app/features/authentication/widgets/common_app_bar.dart';
import 'package:tictok_app/features/authentication/widgets/common_buttons.dart';
import 'package:tictok_app/features/authentication/widgets/common_text_styles.dart';

class CustomizeExperienceScreen extends StatefulWidget {
  const CustomizeExperienceScreen({super.key, required this.data});
  final SignUpData data;

  @override
  State<CustomizeExperienceScreen> createState() =>
      _CustomizeExperienceScreenState();
}

class _CustomizeExperienceScreenState extends State<CustomizeExperienceScreen> {
  bool _enabled = true;

  void _onNext() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ConfirmAccountScreen(
          data: widget.data.copyWith(trackingEnabled: _enabled),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TwitterAppBar(),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              // H1
              const Text(
                'Customize your experience',
                style: AppTextStyles.headline,
              ),
              Gaps.v32,

              // 제목
              const Text(
                'Track where you see Twitter content across the web',
                style: AppTextStyles.subtitle,
              ),
              Gaps.v12,

              // 설명문 + Switch (row)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 설명문
                  const Expanded(
                    child: Text(
                      'Twitter uses this data to personalize your experience. '
                      'This web browsing history will never be stored with your name, '
                      'email, or phone number.',
                      style: AppTextStyles.body,
                    ),
                  ),
                  Gaps.h12,
                  // 스위치
                  Transform.scale(
                    scale: 0.95, // 스샷 비율 느낌
                    child: CupertinoSwitch(
                      value: _enabled,
                      onChanged: (v) => setState(() => _enabled = v),
                      activeTrackColor: AppColors.okGreen,
                    ),
                  ),
                ],
              ),

              Gaps.v32,

              // 약관 문구 + 링크
              RichText(
                text: TextSpan(
                  style: AppTextStyles.caption,
                  children: [
                    const TextSpan(text: 'By signing up, you agree to our '),
                    TextSpan(
                      text: 'Terms',
                      style: AppTextStyles.link,
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                    const TextSpan(text: ', '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: AppTextStyles.link,
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                    const TextSpan(text: ', and '),
                    TextSpan(
                      text: 'Cookie Use',
                      style: AppTextStyles.link,
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                    const TextSpan(
                      text:
                          '. Twitter may use your contact information, including your email address and phone number for purposes outlined in our Privacy Policy. ',
                    ),
                    TextSpan(
                      text: 'Learn more',
                      style: AppTextStyles.link,
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                  ],
                ),
              ),

              Gaps.v120, // 하단 버튼과 간격(스크롤 시 여백)
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: PillFilledButton(
            label: 'Next',
            onPressed: _enabled ? _onNext : null,
            height: 48,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
