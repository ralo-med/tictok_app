import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:tictok_app/constants/colors.dart';
import 'package:tictok_app/constants/gaps.dart';
import 'package:tictok_app/features/authentication/login_screen.dart';
import 'package:tictok_app/features/authentication/create_account_screen.dart';
import 'package:tictok_app/features/authentication/widgets/google_logo.dart';
import 'package:tictok_app/features/authentication/widgets/common_buttons.dart';
import 'package:tictok_app/features/authentication/widgets/common_divider.dart';
import 'package:tictok_app/features/authentication/widgets/common_text_styles.dart';

class TwitterOnboardingExactScreen extends StatelessWidget {
  const TwitterOnboardingExactScreen({super.key});

  void _goCreate(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const CreateAccountScreen()),
    );
  }

  void _goLogin(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxW = constraints.maxWidth.clamp(0, 520).toDouble();
            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints.tightFor(width: maxW),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: _Body(goCreate: _goCreate, goLogin: _goLogin),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        height: 120,
        padding: const EdgeInsets.only(
          bottom: 32,
          left: 30,
          right: 30,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Text(
              'Have an account already?',
              style: TextStyle(
                fontSize: 13,
              ),
            ),
            const SizedBox(width: 5),
            GestureDetector(
              onTap: () => _goLogin(context),
              child: const Text(
                'Log in',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.twitterBlue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.goCreate, required this.goLogin});

  final void Function(BuildContext) goCreate;
  final void Function(BuildContext) goLogin;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),

        // 상단 트위터 로고
        const Align(
          alignment: Alignment.topCenter,
          child: Icon(
            FontAwesomeIcons.twitter,
            size: 32,
            color: AppColors.twitterBlue,
          ),
        ),

        // 큰 여백 (스크린샷 비율 맞춤)
        const SizedBox(height: 140),

        // 헤드라인 (굵고 크게, line-height 낮게)
        const Text(
          "See what's happening\nin the world right now.",
          textAlign: TextAlign.left,
          style: TextStyle(
            fontSize: 29,
            fontWeight: FontWeight.w800,
            height: 1.2,
            letterSpacing: -0.5,
          ),
        ),

        const SizedBox(height: 140),

        // Google / Apple 버튼 (Outlined pill)
        PillOutlinedButton(
          icon: const GoogleLogo(size: 18),
          label: 'Continue with Google',
          fontWeight: FontWeight.w800,
          onPressed: () {},
        ),
        Gaps.v12,
        PillOutlinedButton(
          icon: const FaIcon(
            FontAwesomeIcons.apple,
            size: 24,
            color: Colors.black,
          ),
          label: 'Continue with Apple',
          fontWeight: FontWeight.w800,
          onPressed: () {},
        ),

        Gaps.v16,

        // or Divider
        const OrDivider(),

        Gaps.v4,

        // Create account (Filled pill, 검정)
        PillFilledButton(
          label: 'Create account',
          onPressed: () => goCreate(context),
        ),

        Gaps.v20,

        // 약관 문구
        const TermsText(),

        const Spacer(),
      ],
    );
  }
}
