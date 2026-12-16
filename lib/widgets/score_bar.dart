import 'package:flutter/material.dart';

class ScoreBar extends StatelessWidget {
  const ScoreBar({super.key, required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: LinearProgressIndicator(value: score / 100, minHeight: 6, semanticsLabel: 'Score $score of 100'),
    );
  }
}
