import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/game_controller.dart';
import '../ds/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../widgets/game_canvas.dart';
import '../widgets/score_display.dart';
import '../widgets/sprite_widget.dart';
import 'game_over_screen.dart';
import 'level_complete_screen.dart';

class GameplayScreen extends StatefulWidget {
  const GameplayScreen({super.key, required this.phase});

  final int phase;

  @override
  State<GameplayScreen> createState() => _GameplayScreenState();
}

class _GameplayScreenState extends State<GameplayScreen> {
  late final GameController _controller;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = GameController(phase: widget.phase);
    // Listen for game-over / win transitions.
    _controller.notifier.addListener(_onStateChanged);
    _timer = Timer.periodic(
      const Duration(milliseconds: 16),
      (_) => _controller.tick(),
    );
  }

  void _onStateChanged() {
    final vm = _controller.currentViewModel;
    if (!vm.isOver) return;
    _timer?.cancel();
    _saveScore(vm.score);
    if (!mounted) return;
    if (vm.isWon) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => LevelCompleteScreen(score: vm.score, phase: vm.phase),
        ),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => GameOverScreen(score: vm.score, phase: vm.phase),
        ),
      );
    }
  }

  Future<void> _saveScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    final best = prefs.getInt('best_score') ?? 0;
    if (score > best) {
      await prefs.setInt('best_score', score);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.notifier.removeListener(_onStateChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: GestureDetector(
        onTap: _controller.tap,
        behavior: HitTestBehavior.opaque,
        child: Stack(
          children: [
            ValueListenableBuilder<FlapViewModel>(
              valueListenable: _controller.notifier,
              builder: (context, vm, _) => Stack(
                children: [
                  GameCanvas(viewModel: vm),
                  Positioned(
                    top: 48,
                    left: 0,
                    right: 0,
                    child: Center(child: ScoreDisplay(score: vm.score)),
                  ),
                  if (!vm.started)
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SpriteWidget(
                            assetPath: 'assets/sprites/tap.png',
                            width: 64,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.labelTapToStart,
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
