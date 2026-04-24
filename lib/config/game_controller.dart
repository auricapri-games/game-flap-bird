import 'package:flutter/foundation.dart';

import '../core/game_rules.dart';
import '../core/game_state.dart';
import '../core/level_generator.dart';
import 'level_params.dart';

class PipeViewModel {
  const PipeViewModel({
    required this.x,
    required this.gapTop,
    required this.gapBottom,
  });

  final double x;
  final double gapTop;
  final double gapBottom;
}

class FlapViewModel {
  const FlapViewModel({
    required this.birdY,
    required this.pipes,
    required this.score,
    required this.targetScore,
    required this.isOver,
    required this.isWon,
    required this.started,
    required this.phase,
  });

  final double birdY;
  final List<PipeViewModel> pipes;
  final int score;
  final int targetScore;
  final bool isOver;
  final bool isWon;
  final bool started;
  final int phase;
}

class GameController {
  GameController({required int phase}) {
    _params = FlapBirdParams.fromPhase(phase);
    _rules = FlapBirdRules(params: _params);
    _state = const FlapBirdGenerator().generate(_params);
    notifier = ValueNotifier<FlapViewModel>(_toViewModel(_state));
  }

  late FlapBirdParams _params;
  late FlapBirdRules _rules;
  late FlapBirdState _state;
  late ValueNotifier<FlapViewModel> notifier;

  FlapViewModel get currentViewModel => notifier.value;

  void tap() => _advance(FlapMove.tap);

  void tick() => _advance(FlapMove.tick);

  void restart() {
    _state = const FlapBirdGenerator().generate(_params);
    notifier.value = _toViewModel(_state);
  }

  void dispose() => notifier.dispose();

  void _advance(FlapMove move) {
    _state = _rules.applyMove(_state, move);
    notifier.value = _toViewModel(_state);
  }

  FlapViewModel _toViewModel(FlapBirdState s) => FlapViewModel(
        birdY: s.birdY,
        pipes: s.pipes
            .map((p) => PipeViewModel(x: p.x, gapTop: p.gapTop, gapBottom: p.gapBottom))
            .toList(),
        score: s.score,
        targetScore: s.targetScore,
        isOver: s.isOver,
        isWon: s.isWon,
        started: s.started,
        phase: s.phase,
      );
}
