const List<String> frenchDayAbbreviations = [
  'LUN.',
  'MAR.',
  'MER.',
  'JEU.',
  'VEN.',
  'SAM.',
  'DIM.',
];

String dayAbbreviation(DateTime date) =>
    frenchDayAbbreviations[date.weekday - 1];

String formatTime(DateTime date) {
  final h = date.hour.toString().padLeft(2, '0');
  final m = date.minute.toString().padLeft(2, '0');
  return '$h:$m';
}
