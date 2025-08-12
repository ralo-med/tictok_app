import 'package:flutter/material.dart';
import 'package:tictok_app/features/authentication/widgets/common_app_bar.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: TwitterAppBar(),
      body: Center(
        child: Text('로그인 화면'),
      ),
    );
  }
}
