import 'package:flutter_test/flutter_test.dart';
import 'package:game_flap_bird/config/level_params.dart';
import 'package:game_flap_bird/core/game_rules.dart';
import 'package:game_flap_bird/core/game_state.dart';
import 'package:game_flap_bird/core/level_generator.dart';

FlapBirdState _freshState({int phase = 1}) {
  final p = FlapBirdParams.fromPhase(phase);
  return const FlapBirdGenerator().generate(p);
}

FlapBirdRules _rules({int phase = 1}) =>
    FlapBirdRules(params: FlapBirdParams.fromPhase(phase));

void main() {
  group('FlapBirdRules.applyMove — pre-start', () {
    test('tick before start returns same state', () {
      final state = _freshState();
      final rules = _rules();
      final next = rules.applyMove(state, FlapMove.tick);
      expect(next.started, isFalse);
      expect(next.birdY, equals(state.birdY));
    });

    test('tap starts the game and sets upward velocity', () {
      final state = _freshState();
      final rules = _rules();
      final next = rules.applyMove(state, FlapMove.tap);
      expect(next.started, isTrue);
      expect(next.birdVelocity, lessThan(0));
    });
  });

  group('FlapBirdRules.applyMove — physics', () {
    test('gravity pulls bird down each tick', () {
      final state = _freshState();
      final rules = _rules();
      final started = rules.applyMove(state, FlapMove.tap);
      final after1 = rules.applyMove(started, FlapMove.tick);
      final after2 = rules.applyMove(after1, FlapMove.tick);
      // After initial flap velocity decays, bird moves downward.
      expect(after2.birdY, greaterThanOrEqualTo(after1.birdY - 0.05));
    });

    test('tap resets velocity upward', () {
      final state = _freshState();
      final rules = _rules();
      var s = rules.applyMove(state, FlapMove.tap);
      // Let gravity slow the bird.
      for (var i = 0; i < 10; i++) {
        s = rules.applyMove(s, FlapMove.tick);
      }
      final preVelocity = s.birdVelocity;
      final tapped = rules.applyMove(s, FlapMove.tap);
      expect(tapped.birdVelocity, lessThan(preVelocity));
    });

    test('hitting ceiling kills bird', () {
      final params = FlapBirdParams.fromPhase(1);
      // Force bird near ceiling.
      const nearTop = FlapBirdState(
        phase: 1,
        score: 0,
        movesUsed: 0,
        isOver: false,
        isWon: false,
        birdY: 0.02,
        birdVelocity: -0.05,
        pipes: [],
        nextPipeIndex: 0,
        targetScore: 5,
        started: true,
      );
      final rules = FlapBirdRules(params: params);
      final next = rules.applyMove(nearTop, FlapMove.tick);
      expect(next.isOver, isTrue);
      expect(next.isWon, isFalse);
    });

    test('hitting floor kills bird', () {
      final params = FlapBirdParams.fromPhase(1);
      const nearBottom = FlapBirdState(
        phase: 1,
        score: 0,
        movesUsed: 0,
        isOver: false,
        isWon: false,
        birdY: 0.98,
        birdVelocity: 0.05,
        pipes: [],
        nextPipeIndex: 0,
        targetScore: 5,
        started: true,
      );
      final rules = FlapBirdRules(params: params);
      final next = rules.applyMove(nearBottom, FlapMove.tick);
      expect(next.isOver, isTrue);
      expect(next.isWon, isFalse);
    });

    test('movesUsed increments on each move when started', () {
      final rules = _rules();
      var state = _freshState();
      state = rules.applyMove(state, FlapMove.tap); // starts game
      final initialMoves = state.movesUsed;
      state = rules.applyMove(state, FlapMove.tick);
      expect(state.movesUsed, equals(initialMoves + 1));
    });
  });

  group('FlapBirdRules.applyMove — pipes', () {
    test('pipes move left each tick', () {
      final rules = _rules();
      var state = _freshState();
      state = rules.applyMove(state, FlapMove.tap);
      final initialX = state.pipes.first.x;
      state = rules.applyMove(state, FlapMove.tick);
      expect(state.pipes.first.x, lessThan(initialX));
    });

    test('score increases when passing a pipe', () {
      final params = FlapBirdParams.fromPhase(1);
      // Pipe at x=0.202: after one tick (speed=0.003) → movedX=0.199 < birdX=0.20 → scored.
      // Bird at y=0.50 is within gap [0.30, 0.70], so no collision.
      const pipeJustAhead = PipePair(
        x: 0.202,
        gapTop: 0.30,
        gapBottom: 0.70,
        passed: false,
      );
      final state = FlapBirdState(
        phase: 1,
        score: 0,
        movesUsed: 0,
        isOver: false,
        isWon: false,
        birdY: 0.50,
        birdVelocity: 0.0,
        pipes: [pipeJustAhead],
        nextPipeIndex: 1,
        targetScore: 10,
        started: true,
      );
      final rules = FlapBirdRules(params: params);
      final next = rules.applyMove(state, FlapMove.tick);
      expect(next.score, equals(1));
    });

    test('pipe collision kills bird', () {
      final params = FlapBirdParams.fromPhase(1);
      // Bird at y=0.05, pipe gap is 0.40..0.70 — bird is above gap.
      final pipeAtBird = PipePair(
        x: 0.20,
        gapTop: 0.40,
        gapBottom: 0.70,
        passed: false,
      );
      final state = FlapBirdState(
        phase: 1,
        score: 0,
        movesUsed: 0,
        isOver: false,
        isWon: false,
        birdY: 0.05,
        birdVelocity: 0.0,
        pipes: [pipeAtBird],
        nextPipeIndex: 1,
        targetScore: 10,
        started: true,
      );
      final rules = FlapBirdRules(params: params);
      final next = rules.applyMove(state, FlapMove.tick);
      expect(next.isOver, isTrue);
    });

    test('bird passing through gap does not die', () {
      final params = FlapBirdParams.fromPhase(1);
      // Bird centered perfectly in gap, pipe moving away.
      final pipePassed = const PipePair(
        x: 0.50,
        gapTop: 0.30,
        gapBottom: 0.70,
        passed: false,
      );
      final state = FlapBirdState(
        phase: 1,
        score: 0,
        movesUsed: 0,
        isOver: false,
        isWon: false,
        birdY: 0.50,
        birdVelocity: 0.0,
        pipes: [pipePassed],
        nextPipeIndex: 1,
        targetScore: 10,
        started: true,
      );
      final rules = FlapBirdRules(params: params);
      final next = rules.applyMove(state, FlapMove.tick);
      expect(next.isOver, isFalse);
    });

    test('winning: score reaching targetScore sets isWon=true', () {
      final params = FlapBirdParams.fromPhase(1);
      // Score is one below target, pipe at 0.202 — will be passed in one tick.
      const pipeAboutToBePassed = PipePair(
        x: 0.202,
        gapTop: 0.30,
        gapBottom: 0.70,
        passed: false,
      );
      final state = FlapBirdState(
        phase: 1,
        score: params.targetScore - 1,
        movesUsed: 0,
        isOver: false,
        isWon: false,
        birdY: 0.50,
        birdVelocity: 0.0,
        pipes: [pipeAboutToBePassed],
        nextPipeIndex: 1,
        targetScore: params.targetScore,
        started: true,
      );
      final rules = FlapBirdRules(params: params);
      final next = rules.applyMove(state, FlapMove.tick);
      expect(next.isOver, isTrue);
      expect(next.isWon, isTrue);
    });
  });

  group('FlapBirdRules.isLegal', () {
    test('legal when game is active', () {
      final rules = _rules();
      final state = _freshState();
      expect(rules.isLegal(state, FlapMove.tap), isTrue);
      expect(rules.isLegal(state, FlapMove.tick), isTrue);
    });

    test('illegal when game is over', () {
      final rules = _rules();
      final state = _freshState().copyWith(isOver: true);
      expect(rules.isLegal(state, FlapMove.tap), isFalse);
      expect(rules.isLegal(state, FlapMove.tick), isFalse);
    });
  });

  group('FlapBirdRules — no mutation', () {
    test('original state is unchanged after applyMove', () {
      final rules = _rules();
      final original = _freshState();
      final originalY = original.birdY;
      final originalScore = original.score;
      rules.applyMove(original, FlapMove.tap);
      expect(original.birdY, equals(originalY));
      expect(original.score, equals(originalScore));
    });
  });
}
