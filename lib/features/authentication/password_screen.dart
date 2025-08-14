import 'package:flutter/material.dart';

import 'package:tictok_app/constants/colors.dart';
import 'package:tictok_app/constants/gaps.dart';

import 'package:tictok_app/features/authentication/widgets/common_app_bar.dart';
import 'package:tictok_app/features/authentication/widgets/common_buttons.dart';
import 'package:tictok_app/features/authentication/widgets/common_text_styles.dart';
import 'package:tictok_app/features/authentication/interests_screen.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  String _password = "";
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _password = _controller.text;
    });
  }

  bool get _isValid => _password.length >= 8;

  void _onNext() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const InterestsScreen(),
      ),
    );
  }

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  void _onClearTap() {
    _controller.clear();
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
                "You'll need a password",
                style: AppTextStyles.headline,
              ),
              Gaps.v12,
              Text(
                "Make sure it's 8 characters or more.",
                style: TextStyle(
                  fontSize: 15,
                  height: 1.35,
                  color: Colors.grey[700],
                ),
              ),
              Gaps.v32,
              TextField(
                controller: _controller,
                focusNode: _focusNode,
                obscureText: _obscureText,
                autocorrect: false,
                enableSuggestions: false,
                decoration: InputDecoration(
                  hintText: "Password",
                  suffix: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // X 아이콘 (텍스트가 있을 때만 표시)
                      if (_password.isNotEmpty)
                        GestureDetector(
                          onTap: _onClearTap,
                          child: const Icon(
                            Icons.cancel_outlined,
                            color: Colors.grey,
                            size: 20,
                          ),
                        ),
                      if (_password.isNotEmpty) const SizedBox(width: 16),
                      // 눈 아이콘
                      GestureDetector(
                        onTap: _toggleObscureText,
                        child: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 16),
                      // 체크 아이콘
                      Icon(
                        Icons.check_circle_rounded,
                        color: _isValid ? AppColors.okGreen : Colors.grey[400],
                        size: 24,
                      ),
                    ],
                  ),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.underline,
                    ),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.underline,
                    ),
                  ),
                ),
                cursorColor: AppColors.black,
              ),
              Gaps.v120,
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingNextButton2(
        onPressed: _isValid ? _onNext : null,
        enabled: _isValid,
      ),
    );
  }
}
