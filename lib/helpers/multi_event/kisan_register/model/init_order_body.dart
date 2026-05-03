class InitOrderBody {
  InitOrderBody({
    required this.eventCode,
    required this.source,
    required this.lang,
    required this.paymentFor,
    required this.clientId,
    required this.people,
  });
  late final String eventCode;
  late final String source;
  late final String lang;
  late final String paymentFor;
  late final String clientId;
  late final List<TicketPerson> people;

  InitOrderBody.fromJson(Map<String, dynamic> json) {
    eventCode = json['event_code'];
    source = json['source'];
    lang = json['lang'];
    paymentFor = json['payment_for'];
    clientId = json['client_id'];
    people =
        List.from(json['people']).map((e) => TicketPerson.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['event_code'] = eventCode;
    data['source'] = source;
    data['lang'] = lang;
    data['payment_for'] = paymentFor;
    data['client_id'] = clientId;
    data['people'] = people.map((e) => e.toJson()).toList();
    return data;
  }
}

class TicketPerson {
  TicketPerson({
    required this.countryCode,
    required this.mobile,
    required this.firstName,
    required this.lastName,
    required this.type,
    this.imageUrl,
    required this.isPhoneContact,
    this.assignedEventDayCode,
    required this.state,
    required this.city,
  });
  late final String countryCode;
  late final String mobile;
  late final String firstName;
  late final String lastName;
  late final String type;
  late final String? imageUrl;
  late final String isPhoneContact;
  late final String? assignedEventDayCode;
  late final String state;
  late final String city;

  TicketPerson.fromJson(Map<String, dynamic> json) {
    countryCode = json['country_code'];
    mobile = json['mobile'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    type = json['type'];
    imageUrl = json['image_url'];
    isPhoneContact = json['is_phone_contact'];
    assignedEventDayCode = json['assigned_event_day_code'];
    state = json['state'];
    city = json['city'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['country_code'] = countryCode;
    data['mobile'] = mobile;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['type'] = type;
    data['image_url'] = imageUrl;
    data['is_phone_contact'] = isPhoneContact;
    data['assigned_event_day_code'] = assignedEventDayCode;
    data['state'] = state;
    data['city'] = city;
    return data;
  }
}
