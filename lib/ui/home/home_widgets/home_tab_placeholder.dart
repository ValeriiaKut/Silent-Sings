import 'package:flutter/material.dart';
import 'package:handle_hero/utils/my_images.dart';
import 'package:handle_hero/widgets/treasure_ui.dart';

class HomeTabPlaceholder extends StatelessWidget {
  const HomeTabPlaceholder({super.key, required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(MyImages.background, fit: BoxFit.cover),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: TreasureWindow(
                title: title,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Icon(icon, size: 64, color: const Color(0xFFD1C27E)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
