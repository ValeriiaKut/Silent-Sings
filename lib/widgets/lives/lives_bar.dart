import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:handle_hero/bloc/level/level_bloc.dart';
import 'package:handle_hero/bloc/level/level_state.dart';
import 'package:handle_hero/widgets/lives/pixel_heart.dart';

class LivesBar extends StatelessWidget {
  const LivesBar({super.key, this.heartSize = 36});

  final double heartSize;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LevelBloc, LevelState>(
      builder: (context, state) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < state.maxLives; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: PixelHeart(
                  filled: i < state.lives,
                  size: heartSize,
                ),
              ),
          ],
        );
      },
    );
  }
}
