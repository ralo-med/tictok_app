import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tictok_app/constants/colors.dart';

class TwitterAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TwitterAppBar({
    super.key,
    this.showCancel = false,
    this.onBackPressed,
    this.centerTitle = true,
  });

  final bool showCancel;
  final VoidCallback? onBackPressed;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: AppColors.transparent,
      shadowColor: AppColors.transparent,
      centerTitle: centerTitle,
      leadingWidth: showCancel ? 88 : null,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      leading: showCancel
          ? TextButton(
              onPressed:
                  onBackPressed ?? () => Navigator.of(context).maybePop(),
              style: TextButton.styleFrom(foregroundColor: AppColors.black),
              child: const Text('Cancel', style: TextStyle(fontSize: 18)),
            )
          : IconButton(
              onPressed:
                  onBackPressed ?? () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back, color: AppColors.black),
            ),
      title: const Icon(
        FontAwesomeIcons.twitter,
        size: 32,
        color: AppColors.twitterBlue,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
