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

//HH:mm
String formatTime(DateTime date) {
  final h = date.hour.toString().padLeft(2, '0');
  final m = date.minute.toString().padLeft(2, '0');
  return '$h:$m';
}

//JJ/MM/AAAA 
String formatDate(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
