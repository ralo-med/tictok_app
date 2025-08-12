import 'package:flutter/material.dart';
import 'package:tictok_app/constants/sizes.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Container(
        height: 1,
        color: Colors.black.withValues(alpha: 0.08),
      ),
    );
    return Row(
      children: [
        line,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: Sizes.size16),
          child: Text(
            'or',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: Sizes.size13,
              color: Colors.black54,
            ),
          ),
        ),
        line,
      ],
    );
  }
}
