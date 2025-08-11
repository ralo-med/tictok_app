import 'package:flutter/material.dart';

class UsernameScreen extends StatelessWidget {
  const UsernameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('사용자명 설정'),
      ),
      body: const Center(
        child: Text('사용자명 설정 화면'),
      ),
    );
  }
}
