import 'package:auricapri_engine/auricapri_engine.dart';
import 'package:meta/meta.dart';

@immutable
class PipePair {
  const PipePair({
    required this.x,
    required this.gapTop,
    required this.gapBottom,
    this.passed = false,
  });

  final double x;
  final double gapTop;
  final double gapBottom;
  final bool passed;

  PipePair copyWith({
    double? x,
    double? gapTop,
    double? gapBottom,
    bool? passed,
  }) =>
      PipePair(
        x: x ?? this.x,
        gapTop: gapTop ?? this.gapTop,
        gapBottom: gapBottom ?? this.gapBottom,
        passed: passed ?? this.passed,
      );

  @override
  bool operator ==(Object other) =>
      other is PipePair &&
      other.x == x &&
      other.gapTop == gapTop &&
      other.gapBottom == gapBottom &&
      other.passed == passed;

  @override
  int get hashCode => Object.hash(x, gapTop, gapBottom, passed);
}

// Deterministic pipe gap generator — shared by generator and rules.
PipePair buildPipe(int index, double x, double gapSize) {
  final gapTop = _gapTopForIndex(index, gapSize);
  return PipePair(x: x, gapTop: gapTop, gapBottom: gapTop + gapSize);
}

double _gapTopForIndex(int index, double gapSize) {
  // LCG hash: deterministic, non-repeating, bounded within safe margins.
  final hash = (index * 1664525 + 1013904223) & 0x7FFFFFFF;
  final range = 1.0 - gapSize - 0.20;
  return 0.10 + (hash % 10000) / 10000.0 * range;
}

class FlapBirdState extends GameState {
  const FlapBirdState({
    required super.phase,
    required super.score,
    required super.movesUsed,
    required super.isOver,
    required super.isWon,
    required this.birdY,
    required this.birdVelocity,
    required this.pipes,
    required this.nextPipeIndex,
    required this.targetScore,
    required this.started,
  });

  final double birdY;
  final double birdVelocity;
  final List<PipePair> pipes;
  final int nextPipeIndex;
  final int targetScore;
  final bool started;

  FlapBirdState copyWith({
    int? phase,
    int? score,
    int? movesUsed,
    bool? isOver,
    bool? isWon,
    double? birdY,
    double? birdVelocity,
    List<PipePair>? pipes,
    int? nextPipeIndex,
    int? targetScore,
    bool? started,
  }) =>
      FlapBirdState(
        phase: phase ?? this.phase,
        score: score ?? this.score,
        movesUsed: movesUsed ?? this.movesUsed,
        isOver: isOver ?? this.isOver,
        isWon: isWon ?? this.isWon,
        birdY: birdY ?? this.birdY,
        birdVelocity: birdVelocity ?? this.birdVelocity,
        pipes: pipes ?? this.pipes,
        nextPipeIndex: nextPipeIndex ?? this.nextPipeIndex,
        targetScore: targetScore ?? this.targetScore,
        started: started ?? this.started,
      );
}
