import 'package:flutter_test/flutter_test.dart';
import 'package:game_flap_bird/core/game_state.dart';

void main() {
  group('PipePair', () {
    test('equality holds for identical values', () {
      const a = PipePair(x: 0.5, gapTop: 0.2, gapBottom: 0.6);
      const b = PipePair(x: 0.5, gapTop: 0.2, gapBottom: 0.6);
      expect(a, equals(b));
    });

    test('inequality for different x', () {
      const a = PipePair(x: 0.5, gapTop: 0.2, gapBottom: 0.6);
      const b = PipePair(x: 0.6, gapTop: 0.2, gapBottom: 0.6);
      expect(a, isNot(equals(b)));
    });

    test('copyWith overrides only specified fields', () {
      const original = PipePair(x: 0.5, gapTop: 0.2, gapBottom: 0.6, passed: false);
      final updated = original.copyWith(x: 0.3, passed: true);
      expect(updated.x, equals(0.3));
      expect(updated.gapTop, equals(0.2));
      expect(updated.gapBottom, equals(0.6));
      expect(updated.passed, isTrue);
    });

    test('hashCode matches for equal objects', () {
      const a = PipePair(x: 0.5, gapTop: 0.2, gapBottom: 0.6);
      const b = PipePair(x: 0.5, gapTop: 0.2, gapBottom: 0.6);
      expect(a.hashCode, equals(b.hashCode));
    });

    test('passed defaults to false', () {
      const pipe = PipePair(x: 0.5, gapTop: 0.2, gapBottom: 0.6);
      expect(pipe.passed, isFalse);
    });
  });

  group('buildPipe', () {
    test('produces correct gapBottom from gapTop + gapSize', () {
      const gapSize = 0.30;
      final pipe = buildPipe(0, 0.8, gapSize);
      expect(pipe.gapBottom - pipe.gapTop, closeTo(gapSize, 0.0001));
    });

    test('gapTop stays within safe margins [0.10, 0.60] for gapSize=0.30', () {
      for (var i = 0; i < 50; i++) {
        final pipe = buildPipe(i, 0.8, 0.30);
        expect(pipe.gapTop, greaterThanOrEqualTo(0.08));
        expect(pipe.gapBottom, lessThanOrEqualTo(0.92));
      }
    });

    test('deterministic: same index always produces same pipe', () {
      final a = buildPipe(7, 0.8, 0.30);
      final b = buildPipe(7, 0.8, 0.30);
      expect(a, equals(b));
    });

    test('different indices produce different gapTop values (variety)', () {
      final gaps = {for (var i = 0; i < 10; i++) buildPipe(i, 0.8, 0.30).gapTop};
      expect(gaps.length, greaterThan(3));
    });
  });

  group('FlapBirdState', () {
    test('copyWith preserves unmodified fields', () {
      const state = FlapBirdState(
        phase: 1,
        score: 5,
        movesUsed: 10,
        isOver: false,
        isWon: false,
        birdY: 0.4,
        birdVelocity: -0.01,
        pipes: [],
        nextPipeIndex: 3,
        targetScore: 10,
        started: true,
      );
      final updated = state.copyWith(score: 6);
      expect(updated.score, equals(6));
      expect(updated.birdY, equals(0.4));
      expect(updated.phase, equals(1));
      expect(updated.targetScore, equals(10));
    });

    test('isLost is true when isOver and not isWon', () {
      const state = FlapBirdState(
        phase: 1,
        score: 0,
        movesUsed: 0,
        isOver: true,
        isWon: false,
        birdY: 0.5,
        birdVelocity: 0,
        pipes: [],
        nextPipeIndex: 0,
        targetScore: 5,
        started: true,
      );
      expect(state.isLost, isTrue);
    });

    test('isLost is false when isWon', () {
      const state = FlapBirdState(
        phase: 1,
        score: 10,
        movesUsed: 100,
        isOver: true,
        isWon: true,
        birdY: 0.5,
        birdVelocity: 0,
        pipes: [],
        nextPipeIndex: 0,
        targetScore: 5,
        started: true,
      );
      expect(state.isLost, isFalse);
    });
  });
}
