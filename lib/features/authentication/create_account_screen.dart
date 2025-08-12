import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';

import 'package:intl/intl.dart';

import 'package:tictok_app/constants/colors.dart';

import 'package:tictok_app/features/authentication/customize_experience_screen.dart';
import 'package:tictok_app/features/authentication/create_account_screen_part2.dart';
import 'package:tictok_app/features/authentication/widgets/common_app_bar.dart';
import 'package:tictok_app/features/authentication/widgets/common_buttons.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  DateTime? _dob;
  bool _showDatePicker = false;

  final _emailReg =
      RegExp(r"^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$");

  DateTime get _maxDate =>
      DateTime.now().subtract(const Duration(days: 365 * 12 + 1));

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  bool get _nameValid => _name.text.trim().isNotEmpty;
  bool get _emailValid => _emailReg.hasMatch(_email.text.trim());
  bool get _dobValid => _dob != null;

  bool get _allValid => _nameValid && _emailValid && _dobValid;

  void _goNext() {
    if (!_allValid) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CustomizeExperienceScreen(
          data: SignUpData(
            name: _name.text.trim(),
            email: _email.text.trim(),
            dob: _dob!,
            trackingEnabled: false,
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime d) => DateFormat('MMMM d, y').format(d);

  Widget _okIcon(bool show) => show
      ? const Icon(Icons.check_circle_rounded,
          color: Color(0xFF0F9D58), size: 24)
      : const SizedBox.shrink();

  InputBorder _uBorder() => const UnderlineInputBorder(
      borderSide: BorderSide(color: AppColors.underline));

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (event) {
        if (!_showDatePicker) return;

        final mq = MediaQuery.of(context);
        const pickerHeight = 250.0;
        final pickerTopY = mq.size.height - pickerHeight - mq.padding.bottom;

        // ↓ 데이트피커 바깥(= 위쪽)을 누르면 닫기
        if (event.position.dy < pickerTopY) {
          FocusScope.of(context).unfocus();
          setState(() => _showDatePicker = false);
        }
      },
      child: Scaffold(
        // 상단: Cancel + 트위터 아이콘(센터)
        appBar: const TwitterAppBar(showCancel: true),

        body: GestureDetector(
          behavior: HitTestBehavior.translucent, // 빈 공간까지 탭 감지
          onTap: () {
            FocusScope.of(context).unfocus();
            if (_showDatePicker) setState(() => _showDatePicker = false);
          },
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  const Text(
                    'Create your account',
                    style: TextStyle(
                      fontSize: 29,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Name
                  const Text('Name', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _name,
                    onChanged: (_) => setState(() {}),
                    onTap: () => setState(() => _showDatePicker = false),
                    style: const TextStyle(
                        fontSize: 16, color: AppColors.linkBlue, height: 1.4),
                    cursorColor: AppColors.linkBlue,
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: const EdgeInsets.only(bottom: 12),
                      border: InputBorder.none,
                      enabledBorder: _uBorder(),
                      focusedBorder: _uBorder(),
                      suffixIconConstraints:
                          const BoxConstraints(minHeight: 32, minWidth: 32),
                      suffixIcon: _okIcon(_nameValid),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Email
                  const Text('Email', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (_) => setState(() {}),
                    onTap: () => setState(() => _showDatePicker = false),
                    style: const TextStyle(
                        fontSize: 16, color: AppColors.linkBlue, height: 1.4),
                    cursorColor: AppColors.linkBlue,
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: const EdgeInsets.only(bottom: 12),
                      border: InputBorder.none,
                      enabledBorder: _uBorder(),
                      focusedBorder: _uBorder(),
                      suffixIconConstraints:
                          const BoxConstraints(minHeight: 32, minWidth: 32),
                      suffixIcon: _okIcon(_emailValid),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Date of birth
                  const Text('Date of birth', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  TextField(
                    readOnly: true,
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      setState(() => _showDatePicker = true);
                    },
                    style: const TextStyle(
                        fontSize: 16, color: AppColors.linkBlue, height: 1.4),
                    cursorColor: AppColors.linkBlue,
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: const EdgeInsets.only(bottom: 12),
                      border: InputBorder.none,
                      enabledBorder: _uBorder(),
                      focusedBorder: _uBorder(),
                      suffixIconConstraints:
                          const BoxConstraints(minHeight: 32, minWidth: 32),
                      suffixIcon: _okIcon(_dobValid),
                      hintText: '',
                      hintStyle: const TextStyle(color: Colors.transparent),
                    ),
                    controller: TextEditingController(
                      text: _dob == null ? '' : _formatDate(_dob!),
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    "This will not be shown publicly. Confirm your own age, even if this account is for a business, a pet, or something else.",
                    style: TextStyle(
                        fontSize: 15, color: Colors.black54, height: 1.4),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),

        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: FloatingNextButton(
          onPressed: _allValid ? _goNext : null,
          enabled: _allValid,
        ),
        bottomNavigationBar: _showDatePicker
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 1,
                    color: Colors.grey.withValues(alpha: 0.3),
                  ),
                  SizedBox(
                    height: 250,
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.date,
                      maximumDate: _maxDate,
                      initialDateTime:
                          _dob ?? _maxDate.subtract(const Duration(days: 1)),
                      onDateTimeChanged: (d) => setState(() => _dob = d),
                    ),
                  ),
                ],
              )
            : null,
      ),
    );
  }
}
