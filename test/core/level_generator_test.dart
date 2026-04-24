import 'package:flutter_test/flutter_test.dart';
import 'package:game_flap_bird/config/level_params.dart';
import 'package:game_flap_bird/core/level_generator.dart';

void main() {
  const generator = FlapBirdGenerator();

  group('FlapBirdGenerator.generate', () {
    test('produces 3 initial pipes', () {
      final params = FlapBirdParams.fromPhase(1);
      final state = generator.generate(params);
      expect(state.pipes.length, equals(3));
    });

    test('bird starts at center (y=0.50)', () {
      final state = generator.generate(FlapBirdParams.fromPhase(1));
      expect(state.birdY, closeTo(0.50, 0.001));
    });

    test('game starts paused (not started)', () {
      final state = generator.generate(FlapBirdParams.fromPhase(1));
      expect(state.started, isFalse);
    });

    test('score starts at 0', () {
      final state = generator.generate(FlapBirdParams.fromPhase(1));
      expect(state.score, equals(0));
    });

    test('isOver starts false', () {
      final state = generator.generate(FlapBirdParams.fromPhase(1));
      expect(state.isOver, isFalse);
    });

    test('nextPipeIndex starts at 3', () {
      final state = generator.generate(FlapBirdParams.fromPhase(1));
      expect(state.nextPipeIndex, equals(3));
    });

    test('all pipes are off to the right of the bird', () {
      final state = generator.generate(FlapBirdParams.fromPhase(1));
      for (final pipe in state.pipes) {
        expect(pipe.x, greaterThan(0.20));
      }
    });

    test('deterministic: same phase produces same state', () {
      final p = FlapBirdParams.fromPhase(3);
      final a = generator.generate(p);
      final b = generator.generate(p);
      expect(a.birdY, equals(b.birdY));
      expect(a.pipes.length, equals(b.pipes.length));
      for (var i = 0; i < a.pipes.length; i++) {
        expect(a.pipes[i].gapTop, closeTo(b.pipes[i].gapTop, 0.0001));
      }
    });

    test('targetScore matches params', () {
      for (final phase in [1, 5, 10]) {
        final p = FlapBirdParams.fromPhase(phase);
        final state = generator.generate(p);
        expect(state.targetScore, equals(p.targetScore));
      }
    });
  });

  group('FlapBirdGenerator.validateSolvable', () {
    test('returns true for all phases 1-100', () {
      for (var phase = 1; phase <= 100; phase++) {
        final p = FlapBirdParams.fromPhase(phase);
        final state = generator.generate(p);
        expect(generator.validateSolvable(state), isTrue, reason: 'phase $phase');
      }
    });

    test('returns false when pipes is empty', () {
      final p = FlapBirdParams.fromPhase(1);
      final baseState = generator.generate(p);
      final emptyState = baseState.copyWith(pipes: []);
      expect(generator.validateSolvable(emptyState), isFalse);
    });
  });
}
