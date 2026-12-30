enum CalendarEventType {
  opening,
  closing,
  renewal,
  milestone,
}

class CalendarEvent {
  final String id;
  final String title;
  final String schemeName;
  final DateTime date;
  final CalendarEventType type;
  final String description;

  const CalendarEvent({
    required this.id,
    required this.title,
    required this.schemeName,
    required this.date,
    required this.type,
    this.description = '',
  });
}
