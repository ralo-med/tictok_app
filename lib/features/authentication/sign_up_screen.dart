import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:tictok_app/features/authentication/login_screen.dart';
import 'package:tictok_app/features/authentication/username_screen.dart';
import 'package:tictok_app/features/authentication/widgets/google_logo.dart';

class TwitterOnboardingExactScreen extends StatelessWidget {
  const TwitterOnboardingExactScreen({super.key});

  static const _twitterBlue = Color(0xFF1DA1F2);
  static const _border = Color(0xFFE6E6E6);
  static const _hint = Color(0x8A000000); // black54

  void _goCreate(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const UsernameScreen()),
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
                  color: TwitterOnboardingExactScreen._twitterBlue,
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
            color: TwitterOnboardingExactScreen._twitterBlue,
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
        _PillOutlinedButton(
          icon: const GoogleLogo(size: 18),
          label: 'Continue with Google',
          fontWeight: FontWeight.w800,
          onPressed: () {},
        ),
        const SizedBox(height: 12),
        _PillOutlinedButton(
          icon: const FaIcon(
            FontAwesomeIcons.apple,
            size: 24,
            color: Colors.black,
          ),
          label: 'Continue with Apple',
          fontWeight: FontWeight.w800,
          onPressed: () {},
        ),

        const SizedBox(height: 16),

        // or Divider
        const _OrDivider(),

        const SizedBox(height: 4),

        // Create account (Filled pill, 검정)
        _PillFilledButton(
          label: 'Create account',
          onPressed: () => goCreate(context),
        ),

        const SizedBox(height: 20),

        // 약관 문구
        _TermsText(),

        const Spacer(),
      ],
    );
  }
}

class _PillOutlinedButton extends StatelessWidget {
  const _PillOutlinedButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.fontWeight,
  });

  final String label;
  final VoidCallback onPressed;
  final Widget? icon;
  final FontWeight? fontWeight;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon ?? const SizedBox.shrink(),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: fontWeight ?? FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        style: OutlinedButton.styleFrom(
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 0),
          side: const BorderSide(
            color: TwitterOnboardingExactScreen._border,
            width: 1.0,
          ),
          shape: const StadiumBorder(),
        ),
      ),
    );
  }
}

class _PillFilledButton extends StatelessWidget {
  const _PillFilledButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          shape: const StadiumBorder(),
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 0),
          textStyle: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        child: Text(label),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Container(
        height: 1,
        color: Colors.black.withOpacity(0.08),
      ),
    );
    return Row(
      children: [
        line,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'or',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
        ),
        line,
      ],
    );
  }
}

class _TermsText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const linkStyle = TextStyle(
      color: TwitterOnboardingExactScreen._twitterBlue,
      decoration: TextDecoration.none,
    );

    return RichText(
      textAlign: TextAlign.left,
      text: const TextSpan(
        style: TextStyle(
          fontSize: 15,
          height: 1.4,
          color: TwitterOnboardingExactScreen._hint,
        ),
        children: [
          TextSpan(text: "By signing up, you agree to our "),
          TextSpan(text: "Terms", style: linkStyle),
          TextSpan(text: ",\n"),
          TextSpan(text: "Privacy Policy", style: linkStyle),
          TextSpan(text: ", and "),
          TextSpan(text: "Cookie Use", style: linkStyle),
          TextSpan(text: "."),
        ],
      ),
    );
  }
}
