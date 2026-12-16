class Result {
  Result(int score, this.label, [this.tips = const []]) : score = score.clamp(0, 100);

  final int score;
  final String label;
  final List<String> tips;
}
