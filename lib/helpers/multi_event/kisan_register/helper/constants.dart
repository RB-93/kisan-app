import '../../../../constants.dart';
import '../../../../environments/environment.dart';
import '../model/event_details.dart';
import '../model/profile.dart';

String kEventCode = eventCode!;
int kEventId = eventId;
String kEventTitle = '';
int? kCompanyId;
String? layoutlink;
bool isMultiEntryAssignedForCurrentEvent = false;

Map<String, String> eventAction = {
  'event_details': 'event_details',
  'event_register': 'event_register',
};

bool isEventDetailsJourney = false;
bool isFromHomescreen = false;

EventDetailsResponse? kEventDetailsResponse;
EventDetailsResponse? kEventDetailsInfoResponse;
late KisanProfile kProfile;
