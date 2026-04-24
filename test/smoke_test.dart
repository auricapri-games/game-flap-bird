import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_flap_bird/config/level_params.dart';
import 'package:game_flap_bird/core/level_generator.dart';
import 'package:game_flap_bird/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('App smoke', () {
    testWidgets('app boots without crashing', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(const GameFlapBirdApp());
      // Verify the first frame renders.
      expect(find.byType(MaterialApp), findsOneWidget);
      // Advance past the splash timer (2 s) so no pending timer remains.
      await tester.pump(const Duration(seconds: 3));
      // Settle any navigation animation.
      await tester.pumpAndSettle();
    });
  });

  group('Generator solvability — 100 phases', () {
    const generator = FlapBirdGenerator();

    test('all phases 1..100 produce solvable levels', () {
      for (var phase = 1; phase <= 100; phase++) {
        final params = FlapBirdParams.fromPhase(phase);
        final state = generator.generate(params);
        expect(
          generator.validateSolvable(state),
          isTrue,
          reason: 'Phase $phase failed solvability check',
        );
      }
    });

    test('all phases produce correct pipe count', () {
      for (var phase = 1; phase <= 100; phase++) {
        final state = generator.generate(FlapBirdParams.fromPhase(phase));
        expect(state.pipes.length, equals(3), reason: 'Phase $phase');
      }
    });

    test('all phases produce valid gap sizes', () {
      for (var phase = 1; phase <= 100; phase++) {
        final p = FlapBirdParams.fromPhase(phase);
        final state = generator.generate(p);
        for (final pipe in state.pipes) {
          final gapH = pipe.gapBottom - pipe.gapTop;
          expect(gapH, greaterThanOrEqualTo(0.15), reason: 'Phase $phase gap too small');
          expect(pipe.gapTop, greaterThanOrEqualTo(0.08), reason: 'Phase $phase too close to top');
          expect(pipe.gapBottom, lessThanOrEqualTo(0.92), reason: 'Phase $phase too close to bottom');
        }
      }
    });
  });
}
