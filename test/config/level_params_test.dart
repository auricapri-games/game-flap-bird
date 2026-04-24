import 'package:flutter_test/flutter_test.dart';
import 'package:game_flap_bird/config/level_params.dart';

void main() {
  group('FlapBirdParams.fromPhase', () {
    test('phase 1 produces reasonable defaults', () {
      final p = FlapBirdParams.fromPhase(1);
      expect(p.phase, equals(1));
      expect(p.seed, equals(1));
      expect(p.gapSize, inInclusiveRange(0.22, 0.36));
      expect(p.pipeSpeed, greaterThan(0.0));
      expect(p.gravity, greaterThan(0.0));
      expect(p.flapStrength, lessThan(0.0));
      expect(p.targetScore, greaterThan(0));
    });

    test('higher phases have smaller gaps (harder)', () {
      final easy = FlapBirdParams.fromPhase(1);
      final hard = FlapBirdParams.fromPhase(20);
      expect(hard.gapSize, lessThan(easy.gapSize));
    });

    test('higher phases have faster pipes', () {
      final easy = FlapBirdParams.fromPhase(1);
      final hard = FlapBirdParams.fromPhase(20);
      expect(hard.pipeSpeed, greaterThan(easy.pipeSpeed));
    });

    test('higher phases have higher targetScore', () {
      final p1 = FlapBirdParams.fromPhase(1);
      final p5 = FlapBirdParams.fromPhase(5);
      expect(p5.targetScore, greaterThan(p1.targetScore));
    });

    test('gapSize is clamped: never below 0.22 or above 0.36', () {
      for (var phase = 1; phase <= 200; phase++) {
        final p = FlapBirdParams.fromPhase(phase);
        expect(p.gapSize, inInclusiveRange(0.22, 0.36));
      }
    });

    test('pipeSpeed is clamped: never exceeds 0.0080', () {
      for (var phase = 1; phase <= 200; phase++) {
        final p = FlapBirdParams.fromPhase(phase);
        expect(p.pipeSpeed, inInclusiveRange(0.0030, 0.0080));
      }
    });

    test('equality: same phase = same params', () {
      final a = FlapBirdParams.fromPhase(7);
      final b = FlapBirdParams.fromPhase(7);
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
    });

    test('inequality: different phases', () {
      final a = FlapBirdParams.fromPhase(1);
      final b = FlapBirdParams.fromPhase(2);
      expect(a, isNot(equals(b)));
    });

    test('pipeWidth is a positive constant', () {
      expect(FlapBirdParams.pipeWidth, greaterThan(0.0));
    });
  });
}
