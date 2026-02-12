Map<DateTime, Map<String, dynamic>> mapEventsByDate(
  List<Map<String, dynamic>> events,
) {
  final Map<DateTime, Map<String, dynamic>> map = {};

  for (var e in events) {
    final d = DateTime.parse(e['eventDate']);
    map[DateTime(d.year, d.month, d.day)] = e;
  }
  return map;
}
