import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:tictok_app/constants/colors.dart';
import 'package:tictok_app/constants/gaps.dart';
import 'package:tictok_app/features/authentication/confirmation_code_screen.dart';
import 'package:tictok_app/features/authentication/widgets/common_app_bar.dart';
import 'package:tictok_app/features/authentication/widgets/common_buttons.dart';
import 'package:tictok_app/features/authentication/widgets/common_text_styles.dart';

// 회원가입 데이터 모델
class SignUpData {
  final String name;
  final String email;
  final DateTime dob;
  final bool trackingEnabled; // Customize에서의 스위치 값

  const SignUpData({
    required this.name,
    required this.email,
    required this.dob,
    required this.trackingEnabled,
  });

  SignUpData copyWith({
    String? name,
    String? email,
    DateTime? dob,
    bool? trackingEnabled,
  }) {
    return SignUpData(
      name: name ?? this.name,
      email: email ?? this.email,
      dob: dob ?? this.dob,
      trackingEnabled: trackingEnabled ?? this.trackingEnabled,
    );
  }
}

class ConfirmAccountScreen extends StatelessWidget {
  const ConfirmAccountScreen({super.key, required this.data});
  final SignUpData data;

  String _fmt(DateTime d) => DateFormat('MMMM d, y').format(d);

  void _onSignUp(BuildContext context) async {
    // TODO: 실제 회원가입 API 호출
    // 성공 시 인증 코드 화면으로 이동
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => VerifyCodeScreen(email: data.email),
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
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6),
              const Text(
                'Create your account',
                style: AppTextStyles.headline,
              ),
              Gaps.v32,
              _ReviewField(label: 'Name', value: data.name),
              const SizedBox(height: 20),
              _ReviewField(label: 'Email', value: data.email),
              const SizedBox(height: 20),
              _ReviewField(label: 'Date of birth', value: _fmt(data.dob)),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 약관 문구 + 링크
          const DetailedTermsText(),
          // Sign up 버튼
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: PillFilledButton(
                label: 'Sign up',
                onPressed: () => _onSignUp(context),
                backgroundColor: AppColors.linkBlue,
                height: 48,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 읽기 전용 필드(밑줄 + 오른쪽 초록 체크)
class _ReviewField extends StatelessWidget {
  const _ReviewField({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 8),
        Stack(
          children: [
            // 값 + 밑줄
            Padding(
              padding: const EdgeInsets.only(right: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                        fontSize: 17, height: 1.35, color: AppColors.linkBlue),
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: AppColors.underline),
                ],
              ),
            ),
            const Positioned(
              right: 0,
              top: 0,
              child: Icon(Icons.check_circle_rounded,
                  color: AppColors.okGreen, size: 24),
            ),
          ],
        ),
      ],
    );
  }
}
