import '../models/calendar_event.dart';

class CalendarService {
  List<CalendarEvent> getEvents() {
    return [
      CalendarEvent(
        id: 'ev-1',
        title: 'Applications Open',
        schemeName: 'Digital Citizen Scholarship',
        date: DateTime(2027, 1, 15),
        type: CalendarEventType.opening,
        description: 'Online portal opens for fresh applications.',
      ),
      CalendarEvent(
        id: 'ev-2',
        title: 'Renewal Window Starts',
        schemeName: 'Senior Citizen Welfare Scheme',
        date: DateTime(2027, 1, 20),
        type: CalendarEventType.renewal,
        description: 'Existing beneficiaries can submit annual renewals.',
      ),
      CalendarEvent(
        id: 'ev-3',
        title: 'Document Verification Camp',
        schemeName: 'Youth Skill Development Grant',
        date: DateTime(2027, 2, 10),
        type: CalendarEventType.milestone,
        description: 'Regional centers verify uploaded certificates.',
      ),
      CalendarEvent(
        id: 'ev-4',
        title: 'Renewal Deadline',
        schemeName: 'Senior Citizen Welfare Scheme',
        date: DateTime(2027, 2, 28),
        type: CalendarEventType.renewal,
        description: 'Last date to complete renewal without late fee.',
      ),
      CalendarEvent(
        id: 'ev-5',
        title: 'Application Closing Date',
        schemeName: 'Digital Citizen Scholarship',
        date: DateTime(2027, 3, 31),
        type: CalendarEventType.closing,
        description: 'Final day to submit scholarship applications.',
      ),
      CalendarEvent(
        id: 'ev-6',
        title: 'Merit List Publication',
        schemeName: 'Digital Citizen Scholarship',
        date: DateTime(2027, 4, 15),
        type: CalendarEventType.milestone,
        description: 'Verified beneficiary list published online.',
      ),
    ];
  }
}
