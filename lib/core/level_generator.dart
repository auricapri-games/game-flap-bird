import 'package:auricapri_engine/auricapri_engine.dart';

import '../config/level_params.dart';
import 'game_state.dart';

class FlapBirdGenerator extends LevelGenerator<FlapBirdParams, FlapBirdState> {
  const FlapBirdGenerator();

  @override
  FlapBirdState generate(FlapBirdParams p) {
    final pipes = <PipePair>[];
    // 3 initial pipes, spaced so the bird has time to react before the first.
    for (var i = 0; i < 3; i++) {
      final x = 0.70 + i * p.pipeSpacing;
      pipes.add(buildPipe(i, x, p.gapSize));
    }
    return FlapBirdState(
      phase: p.phase,
      score: 0,
      movesUsed: 0,
      isOver: false,
      isWon: false,
      birdY: 0.50,
      birdVelocity: 0.0,
      pipes: List.unmodifiable(pipes),
      nextPipeIndex: 3,
      targetScore: p.targetScore,
      started: false,
    );
  }

  @override
  bool validateSolvable(FlapBirdState state) {
    if (state.pipes.isEmpty) return false;
    // By-construction guarantee: every gap is within reachable bounds.
    return state.pipes.every(
      (p) =>
          p.gapTop >= 0.08 &&
          p.gapBottom <= 0.92 &&
          (p.gapBottom - p.gapTop) >= 0.15,
    );
  }
}
