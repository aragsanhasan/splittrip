String isoInDays(int offset, [DateTime? now]) {
  final n = now ?? DateTime.now();
  final d = DateTime(n.year, n.month, n.day + offset);
  String pad(int v) => v.toString().padLeft(2, '0');
  return '${d.year}-${pad(d.month)}-${pad(d.day)}';
}

int daysUntil(DateTime target, [DateTime? now]) {
  final n = now ?? DateTime.now();
  final today = DateTime.utc(n.year, n.month, n.day);
  return DateTime.utc(target.year, target.month, target.day).difference(today).inDays;
}
