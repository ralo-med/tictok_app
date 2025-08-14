import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tictok_app/constants/colors.dart';

import 'package:tictok_app/constants/sizes.dart';

class PillOutlinedButton extends StatelessWidget {
  const PillOutlinedButton({
    super.key,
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
      height: Sizes.size52,
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon ?? const SizedBox.shrink(),
        label: Text(
          label,
          style: TextStyle(
            fontSize: Sizes.size16,
            fontWeight: fontWeight ?? FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        style: OutlinedButton.styleFrom(
          elevation: 0,
          surfaceTintColor: AppColors.transparent,
          backgroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 0),
          side: const BorderSide(
            color: AppColors.border,
            width: 1.0,
          ),
          shape: const StadiumBorder(),
        ),
      ),
    );
  }
}

class PillFilledButton extends StatelessWidget {
  const PillFilledButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.disabledBackgroundColor,
    this.disabledForegroundColor,
    this.height,
    this.fontSize,
    this.fontWeight,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? disabledBackgroundColor;
  final Color? disabledForegroundColor;
  final double? height;
  final double? fontSize;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? Sizes.size52,
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          elevation: 0,
          surfaceTintColor: AppColors.transparent,
          shape: const StadiumBorder(),
          backgroundColor: backgroundColor ?? AppColors.black,
          foregroundColor: foregroundColor ?? AppColors.white,
          disabledBackgroundColor: disabledBackgroundColor ?? Colors.grey[600],
          disabledForegroundColor: disabledForegroundColor ?? Colors.grey[400],
          padding: const EdgeInsets.symmetric(horizontal: 0),
          textStyle: TextStyle(
            fontSize: fontSize ?? Sizes.size17,
            fontWeight: fontWeight ?? FontWeight.w800,
          ),
        ),
        child: Text(label),
      ),
    );
  }
}

class FloatingNextButton extends StatelessWidget {
  const FloatingNextButton({
    super.key,
    required this.onPressed,
    this.enabled = true,
  });

  final VoidCallback? onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: Sizes.size24),
      child: FilledButton(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.black,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: Colors.grey[600],
          disabledForegroundColor: Colors.grey[400],
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(
            horizontal: Sizes.size20,
            vertical: Sizes.size8,
          ),
          textStyle: const TextStyle(
            fontSize: Sizes.size17,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: const Text('Next'),
      ),
    );
  }
}

class FloatingNextButton2 extends StatelessWidget {
  const FloatingNextButton2({
    super.key,
    required this.onPressed,
    this.enabled = true,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final bool enabled;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: Sizes.size24, vertical: 16),
      child: SizedBox(
        height: Sizes.size48,
        width: double.infinity,
        child: FilledButton(
          onPressed: enabled && !isLoading ? onPressed : null,
          style: FilledButton.styleFrom(
            elevation: 0,
            surfaceTintColor: AppColors.transparent,
            shape: const StadiumBorder(),
            backgroundColor: AppColors.black,
            foregroundColor: AppColors.white,
            disabledBackgroundColor:
                isLoading ? AppColors.black : Colors.grey[600],
            disabledForegroundColor:
                isLoading ? AppColors.white : Colors.grey[400],
            padding: const EdgeInsets.symmetric(horizontal: 0),
            textStyle: const TextStyle(
              fontSize: Sizes.size17,
              fontWeight: FontWeight.w600,
            ),
          ),
          child: isLoading
              ? const CupertinoActivityIndicator(color: AppColors.white)
              : const Text('Next'),
        ),
      ),
    );
  }
}
