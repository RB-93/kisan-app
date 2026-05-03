import 'package:kisan_lite/helpers/multi_event/kisan_register/model/event_details.dart';

class TicketFormField {
  TicketFormField(this.formFields);

  final EventRegistrationFields formFields;

  String get fieldInputType {
    return formFields.inputType!;
  }

  String get fieldDisplayName {
    return formFields.displayName!;
  }

  String get fieldOptions {
    return formFields.options!;
  }

  bool get fieldIsRequired {
    return formFields.isRegisterRequired!;
  }

  List<int> get regFieldId {
    return formFields.eventRegisterTypeIds!;
  }

  String? get regFieldColumnName {
    return formFields.registerPeopleColumnName!;
  }
}
