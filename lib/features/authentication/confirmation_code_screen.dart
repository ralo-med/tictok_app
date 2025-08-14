import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:tictok_app/constants/colors.dart';
import 'package:tictok_app/constants/gaps.dart';
import 'package:tictok_app/constants/sizes.dart';
import 'package:tictok_app/features/authentication/widgets/common_app_bar.dart';
import 'package:tictok_app/features/authentication/widgets/common_buttons.dart';
import 'package:tictok_app/features/authentication/widgets/common_text_styles.dart';
import 'package:tictok_app/features/authentication/password_screen.dart';

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({
    super.key,
    required this.email,
    this.length = 6,
  });

  final String email;
  final int length;

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  String _code = "";
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _code = _controller.text);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  bool get _isFilled => _code.length == widget.length;

  void _onNext() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const PasswordScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
                'We sent you a code',
                style: AppTextStyles.headline,
              ),
              Gaps.v32,
              Text(
                'Enter it below to verify\n${widget.email}.',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.35,
                  color: Colors.grey[700],
                ),
              ),
              Gaps.v32,
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _focusNode.requestFocus(),
                child: _OtpSlots(code: _code, length: widget.length),
              ),
              Offstage(
                offstage: false,
                child: TextField(
                  autofocus: true,
                  focusNode: _focusNode,
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(widget.length),
                  ],
                  autofillHints: const [AutofillHints.oneTimeCode],
                  decoration: const InputDecoration(border: InputBorder.none),
                  style: const TextStyle(color: Colors.transparent, height: 0),
                  cursorColor: Colors.transparent,
                  showCursor: false,
                ),
              ),
              Gaps.v120,
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: Sizes.size24),
            child: Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: () {
                  // TODO: 코드 재전송
                },
                child: const Text(
                  "Didn't receive email?",
                  style: AppTextStyles.link,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          FloatingNextButton2(
            onPressed: _isFilled ? _onNext : null,
            enabled: _isFilled,
            isLoading: _isLoading,
          ),
        ],
      ),
    );
  }
}

class _OtpSlots extends StatelessWidget {
  const _OtpSlots({required this.code, required this.length});

  final String code;
  final int length;

  @override
  Widget build(BuildContext context) {
    final isComplete = code.length == length;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(length, (i) {
            final isActive = i == code.length && code.length < length;
            final hasDigit = i < code.length;
            return SizedBox(
              width: 36,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 35,
                    child: Text(
                      hasDigit ? code[i] : ' ',
                      style: const TextStyle(
                          fontSize: 29, fontWeight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: isActive ? 3 : 2,
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.black : Colors.grey[400],
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
        if (isComplete) ...[
          const SizedBox(height: 24),
          const Icon(
            Icons.check_circle_rounded,
            color: AppColors.okGreen,
            size: 32,
          ),
        ],
      ],
    );
  }
}
