import 'package:flutter/material.dart';
import 'package:handle_hero/utils/my_images.dart';

class StatueCameraButton extends StatelessWidget {
  const StatueCameraButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Image.asset(MyImages.statue, width: 400),
    );
  }
}
