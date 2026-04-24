import 'package:flutter/widgets.dart';

import '../config/game_controller.dart';
import '../config/level_params.dart';

class GameCanvas extends StatelessWidget {
  const GameCanvas({super.key, required this.viewModel});

  final FlapViewModel viewModel;

  static const double _birdX = 0.20;
  static const double _birdSize = 0.10;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;
          return Stack(
            children: [
              // Background sprite.
              Positioned.fill(
                child: Image.asset('assets/sprites/background.png', fit: BoxFit.cover),
              ),
              // Pipes.
              for (final pipe in viewModel.pipes) ..._buildPipe(pipe, w, h),
              // Bird (animated via frame cycling is left to enhancements).
              Positioned(
                left: _birdX * w - _birdSize * w / 2,
                top: viewModel.birdY * h - _birdSize * h / 2,
                width: _birdSize * w,
                height: _birdSize * h,
                child: Image.asset('assets/sprites/planeBlue1.png', fit: BoxFit.contain),
              ),
            ],
          );
        },
      );

  List<Widget> _buildPipe(PipeViewModel pipe, double w, double h) {
    final pipeW = FlapBirdParams.pipeWidth * w;
    final left = pipe.x * w - pipeW / 2;
    final topHeight = pipe.gapTop * h;
    final bottomTop = pipe.gapBottom * h;
    final bottomHeight = h - bottomTop;

    return [
      // Top rock (inverted).
      if (topHeight > 0)
        Positioned(
          left: left,
          top: 0,
          width: pipeW,
          height: topHeight,
          child: Image.asset('assets/sprites/rockDown.png', fit: BoxFit.fill),
        ),
      // Bottom rock.
      if (bottomHeight > 0)
        Positioned(
          left: left,
          top: bottomTop,
          width: pipeW,
          height: bottomHeight,
          child: Image.asset('assets/sprites/rock.png', fit: BoxFit.fill),
        ),
    ];
  }
}
