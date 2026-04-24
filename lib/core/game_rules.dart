import 'package:auricapri_engine/auricapri_engine.dart';

import '../config/level_params.dart';
import 'game_state.dart';

enum FlapMove { tick, tap }

class FlapBirdRules extends GameRules<FlapBirdParams, FlapBirdState, FlapMove> {
  const FlapBirdRules({required this.params});

  final FlapBirdParams params;

  static const double _birdRadius = 0.038;
  static const double _birdX = 0.20;

  @override
  FlapBirdState applyMove(FlapBirdState state, FlapMove move) {
    if (state.isOver) return state;

    // Game hasn't started yet — only a tap can start it.
    if (!state.started) {
      if (move == FlapMove.tap) {
        return state.copyWith(started: true, birdVelocity: params.flapStrength);
      }
      return state;
    }

    var velocity = state.birdVelocity;
    if (move == FlapMove.tap) {
      velocity = params.flapStrength;
    }

    // Gravity: accelerate downward, cap at terminal velocity.
    velocity = (velocity + params.gravity).clamp(-0.03, params.terminalVelocity);
    final birdY = state.birdY + velocity;

    // Hit ceiling or floor → dead.
    if (birdY - _birdRadius < 0.0 || birdY + _birdRadius > 1.0) {
      return state.copyWith(
        isOver: true,
        birdY: birdY.clamp(0.0, 1.0),
        birdVelocity: velocity,
        movesUsed: state.movesUsed + 1,
      );
    }

    final result = _advancePipes(state, birdY);
    final newPipes = result.$1;
    var newScore = result.$2;
    final dead = result.$3;
    var nextPipeIndex = result.$4;
    final maxPipeX = result.$5;

    if (dead) {
      return state.copyWith(
        isOver: true,
        birdY: birdY,
        birdVelocity: velocity,
        score: newScore,
        pipes: List.unmodifiable(newPipes),
        nextPipeIndex: nextPipeIndex,
        movesUsed: state.movesUsed + 1,
      );
    }

    // Add replacement pipes for any that exited the screen.
    while (newPipes.length < 3) {
      final x = maxPipeX + params.pipeSpacing * (3 - newPipes.length);
      newPipes.add(buildPipe(nextPipeIndex++, x, params.gapSize));
    }

    final won = newScore >= state.targetScore;
    return state.copyWith(
      birdY: birdY,
      birdVelocity: velocity,
      score: newScore,
      pipes: List.unmodifiable(newPipes),
      nextPipeIndex: nextPipeIndex,
      movesUsed: state.movesUsed + 1,
      isOver: won,
      isWon: won,
    );
  }

  // Returns (updatedPipes, score, dead, nextPipeIndex, maxPipeX).
  (List<PipePair>, int, bool, int, double) _advancePipes(FlapBirdState state, double birdY) {
    final newPipes = <PipePair>[];
    var newScore = state.score;
    var dead = false;
    var nextPipeIndex = state.nextPipeIndex;
    var maxX = 0.0;

    for (final pipe in state.pipes) {
      final movedX = pipe.x - params.pipeSpeed;

      // Pipe scrolled off the left → drop it (we'll add a replacement later).
      if (movedX + FlapBirdParams.pipeWidth / 2 < 0.0) {
        nextPipeIndex++;
        continue;
      }

      if (movedX > maxX) maxX = movedX;

      // Scoring: pipe center has passed the bird's x position.
      final nowPassed = movedX < _birdX;
      if (nowPassed && !pipe.passed) newScore++;

      // Collision: horizontal overlap with pipe column.
      final left = movedX - FlapBirdParams.pipeWidth / 2;
      final right = movedX + FlapBirdParams.pipeWidth / 2;
      if (_birdX + _birdRadius > left && _birdX - _birdRadius < right) {
        if (birdY - _birdRadius < pipe.gapTop || birdY + _birdRadius > pipe.gapBottom) {
          dead = true;
        }
      }

      newPipes.add(pipe.copyWith(x: movedX, passed: nowPassed));
    }

    return (newPipes, newScore, dead, nextPipeIndex, maxX);
  }

  @override
  bool isLegal(FlapBirdState state, FlapMove move) => !state.isOver;
}
