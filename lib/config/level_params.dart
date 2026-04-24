import 'package:auricapri_engine/auricapri_engine.dart';

class FlapBirdParams extends LevelParams {
  const FlapBirdParams({
    required super.phase,
    required super.seed,
    required this.gapSize,
    required this.pipeSpeed,
    required this.pipeSpacing,
    required this.gravity,
    required this.flapStrength,
    required this.targetScore,
    required this.terminalVelocity,
  });

  final double gapSize;
  final double pipeSpeed;
  final double pipeSpacing;
  final double gravity;
  final double flapStrength;
  final int targetScore;
  final double terminalVelocity;

  static const double _pipeWidthNorm = 0.13;
  static double get pipeWidth => _pipeWidthNorm;

  factory FlapBirdParams.fromPhase(int phase) {
    assert(phase >= 1, 'phase must be >= 1');
    return FlapBirdParams(
      phase: phase,
      seed: phase,
      gapSize: (0.36 - (phase - 1) * 0.004).clamp(0.22, 0.36),
      pipeSpeed: (0.0030 + (phase - 1) * 0.00015).clamp(0.0030, 0.0080),
      pipeSpacing: (0.60 - (phase - 1) * 0.008).clamp(0.42, 0.60),
      gravity: 0.00055,
      flapStrength: -0.012,
      targetScore: 5 + (phase - 1) * 2,
      terminalVelocity: 0.020,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is FlapBirdParams &&
      other.phase == phase &&
      other.seed == seed &&
      other.gapSize == gapSize &&
      other.pipeSpeed == pipeSpeed &&
      other.pipeSpacing == pipeSpacing &&
      other.gravity == gravity &&
      other.flapStrength == flapStrength &&
      other.targetScore == targetScore &&
      other.terminalVelocity == terminalVelocity;

  @override
  int get hashCode => Object.hash(
        phase,
        seed,
        gapSize,
        pipeSpeed,
        pipeSpacing,
        gravity,
        flapStrength,
        targetScore,
        terminalVelocity,
      );
}
