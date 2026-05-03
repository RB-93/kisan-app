import 'package:intl/intl.dart';

class Webinar {
  int? id;
  int? userId;
  String? type;
  late String title;
  String? about;
  String? scheduledDate;
  String? scheduledTime;
  int? duration;
  String? language;
  String? website;
  String? createdDate;
  String? updatedDate;
  String? imagePath;
  bool? isDeleted;
  String? status;
  String? meetingLink;
  String? meetingId;
  String? meetingPassword;
  bool? nature;
  String? shareLink;
  int? audienceSize;
  int? featured;
  String? featuredNote;
  String? imagePathMedium;
  String? imagePathSmall;
  String? price;
  String? masterEventId;
  String? scheduledEndDate;
  String? registerStartDate;
  String? registerEndDate;
  String? displayStartDate;
  String? displayEndDate;
  String? logoCast;
  String? featuredStartDate;
  String? featuredEndDate;
  String? allowedAudience;
  String? aboutHindi;
  String? aboutMarathi;
  String? mediaType;
  String? mediaUrl;
  String? startDate;
  String? endDate;
  String? webinarIds;
  String? eventRegistrationType;
  String? isPaid;
  String? membershipRequired;
  String? deletedDatetime;
  String? deletedByUserid;
  String? pavilionId;
  String? subcategoryIds;
  String? eventNameMarathi;
  String? participationCharges;
  String? eventNameHindi;
  String? eventcode;
  String? eventShortName;
  int? detailVisitorCount;
  String? exhBannerImage;
  String? staticBaseUrl;
  String? emailHeaderImagePath;
  String? invoicePrefix;
  String? receiptPrefix;
  bool? isOffline;
  bool? hasStalls;
  String? quizFormUrl;
  String? quizFormSubmitSummaryUrl;
  String? surveyFormUrl;
  String? surveyFormSubmitSummaryUrl;
  String? pollFormUrl;
  String? pollFormSubmitSummaryUrl;
  String? videoUrl;
  int? whatsappReminderSentUserCount;
  String? eventCalenderImage;
  String? imageMaxColor;
  String? categoryIds;
  String? rescheduledImageUrl;
  String? originalMediaUrl;
  String? catalogueStartDate;
  String? catalogueEndDate;
  String? latitude;
  String? longitude;
  String? address;
  String? mapImageUrl;
  String? layoutLink;
  String? eventNotes;
  String? consecutiveSlotsLimit;
  String? maxSlotsPerDayLimit;
  String? aboutKannada;
  String? aboutGujarati;
  String? aboutTelugu;
  String? aboutTamil;
  String? aboutPunjabi;
  String? aboutBengali;
  String? aboutMalayalam;
  String? aboutOriya;
  String? addressMarathi;
  String? addressHindi;
  String? addressKannada;
  String? addressGujarati;
  String? addressTelugu;
  String? addressTamil;
  String? addressPunjabi;
  String? addressBengali;
  String? addressMalayalam;
  String? addressOriya;
  String? emailFooterImagePath;
  String? emailRegards;
  bool? allowToAddHistoryAfterTicketAssign;
  bool? isDigital;
  String? eventBrochureLink;
  String? eventDashboardLogoWhite;
  String? eventDashboardLogoColor;
  String? paymentFlowLogoWhite;
  String? ticketShortlinkPrefix;
  bool? syncLayoutStand;
  int? registeredCount;
  int? attendeeCount;
  int? addonCount;
  String? imageBigthumbUrl;
  String? eventOrder;
  String? callBackId;
  int? callbackCount;
  String? imageSmallthumbUrl;
  String? organisationName;
  String? firstName;
  String? lastName;
  String? brandname;
  String? mobile;
  int? inEvent;
  List<Addons>? addons;

  String get getDate {
    final date = DateTime.parse(scheduledDate!).day.toString();

    return date;
  }

  String get getMonth {
    final month =
        DateFormat.MMM().format(DateTime.parse(scheduledDate!)).toUpperCase();

    return month;
  }

  String get getDayAndTime {
    final day = '${DateFormat.EEEE().format(DateTime.parse(scheduledDate!))}, ';
    final time = DateFormat.jm()
        .format(DateTime.parse('$scheduledDate $scheduledTime'))
        .toLowerCase();

    return day + time;
  }

  String get getDayAndDate {
    final day = '${DateFormat.EEEE().format(DateTime.parse(scheduledDate!))}, ';
    final date =
        DateFormat('MMM dd yyyy').format(DateTime.parse(scheduledDate!));

    return day + date;
  }

  bool get isLiveWebinar {
    return status == 'live';
  }

  bool isFeaturedTimeUp() {
    DateTime featEndDate = DateFormat('yyyy-MM-dd').parse(featuredEndDate!);
    DateTime webEndDate = DateFormat('yyyy-MM-dd').parse(endDate!);

    if (featEndDate.isAtSameMomentAs(webEndDate)) {
      final e = DateFormat('yyyy-MM-ddTHH:mm:ss')
          .parse(endDate!)
          .millisecondsSinceEpoch;

      int ct = DateTime.now().millisecondsSinceEpoch;

      if (ct <= e) {
        return false;
      }
    } else {
      featEndDate = DateFormat('yyyy-MM-ddTHH:mm:ss').parse(featuredEndDate!);
      webEndDate = DateFormat('yyyy-MM-ddTHH:mm:ss').parse(endDate!);

      if (featEndDate.isBefore(webEndDate)) {
        final f = DateFormat('yyyy-MM-ddTHH:mm:ss')
            .parse(featuredEndDate!)
            .millisecondsSinceEpoch;

        int ct = DateTime.now().millisecondsSinceEpoch;

        if (ct <= f) {
          return false;
        }
      }
    }

    return true;
  }

  String get imgPath {
    return imagePath ?? '';
  }

  String get getShareLink {
    return shareLink ?? '-';
  }

  DateTime get parsedStartDate {
    final hour = DateFormat('yyyy-MM-ddThh:mm:ss').parse(startDate!).hour;
    if (hour == 0) {
      return DateFormat('yyyy-MM-ddThh:mm:ss')
          .parse(startDate!)
          .add(const Duration(hours: 12));
    } else {
      return DateFormat('yyyy-MM-ddThh:mm:ss').parse(startDate!);
    }
  }

  DateTime get parsedEndDate {
    final hour = DateFormat('yyyy-MM-ddThh:mm:ss').parse(endDate!).hour;
    if (hour == 0) {
      return DateFormat('yyyy-MM-ddThh:mm:ss')
          .parse(endDate!)
          .add(const Duration(hours: 12));
    } else {
      return DateFormat('yyyy-MM-ddThh:mm:ss').parse(endDate!);
    }
  }

  Webinar({
    this.id,
    this.userId,
    this.type,
    required this.title,
    this.about,
    this.scheduledDate,
    this.scheduledTime,
    this.duration,
    this.language,
    this.website,
    this.createdDate,
    this.updatedDate,
    this.imagePath,
    this.isDeleted,
    this.status,
    this.meetingLink,
    this.meetingId,
    this.meetingPassword,
    this.nature,
    this.shareLink,
    this.audienceSize,
    this.featured,
    this.featuredNote,
    this.imagePathMedium,
    this.imagePathSmall,
    this.price,
    this.masterEventId,
    this.scheduledEndDate,
    this.registerStartDate,
    this.registerEndDate,
    this.displayStartDate,
    this.displayEndDate,
    this.logoCast,
    this.featuredStartDate,
    this.featuredEndDate,
    this.allowedAudience,
    this.aboutHindi,
    this.aboutMarathi,
    this.mediaType,
    this.mediaUrl,
    this.startDate,
    this.endDate,
    this.webinarIds,
    this.eventRegistrationType,
    this.isPaid,
    this.membershipRequired,
    this.deletedDatetime,
    this.deletedByUserid,
    this.pavilionId,
    this.subcategoryIds,
    this.eventNameMarathi,
    this.participationCharges,
    this.eventNameHindi,
    this.eventcode,
    this.eventShortName,
    this.detailVisitorCount,
    this.exhBannerImage,
    this.staticBaseUrl,
    this.emailHeaderImagePath,
    this.invoicePrefix,
    this.receiptPrefix,
    this.isOffline,
    this.hasStalls,
    this.quizFormUrl,
    this.quizFormSubmitSummaryUrl,
    this.surveyFormUrl,
    this.surveyFormSubmitSummaryUrl,
    this.pollFormUrl,
    this.pollFormSubmitSummaryUrl,
    this.videoUrl,
    this.whatsappReminderSentUserCount,
    this.eventCalenderImage,
    this.imageMaxColor,
    this.categoryIds,
    this.rescheduledImageUrl,
    this.originalMediaUrl,
    this.catalogueStartDate,
    this.catalogueEndDate,
    this.latitude,
    this.longitude,
    this.address,
    this.mapImageUrl,
    this.layoutLink,
    this.eventNotes,
    this.consecutiveSlotsLimit,
    this.maxSlotsPerDayLimit,
    this.aboutKannada,
    this.aboutGujarati,
    this.aboutTelugu,
    this.aboutTamil,
    this.aboutPunjabi,
    this.aboutBengali,
    this.aboutMalayalam,
    this.aboutOriya,
    this.addressMarathi,
    this.addressHindi,
    this.addressKannada,
    this.addressGujarati,
    this.addressTelugu,
    this.addressTamil,
    this.addressPunjabi,
    this.addressBengali,
    this.addressMalayalam,
    this.addressOriya,
    this.emailFooterImagePath,
    this.emailRegards,
    this.allowToAddHistoryAfterTicketAssign,
    this.isDigital,
    this.eventBrochureLink,
    this.eventDashboardLogoWhite,
    this.eventDashboardLogoColor,
    this.paymentFlowLogoWhite,
    this.ticketShortlinkPrefix,
    this.syncLayoutStand,
    this.registeredCount,
    this.attendeeCount,
    this.addonCount,
    this.imageBigthumbUrl,
    this.eventOrder,
    this.callBackId,
    this.callbackCount,
    this.imageSmallthumbUrl,
    this.organisationName,
    this.firstName,
    this.lastName,
    this.brandname,
    this.mobile,
    this.inEvent,
    this.addons,
  });

  Webinar.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    userId = json["user_id"];
    type = json["type"];
    title = json["title"];
    about = json["about"];
    scheduledDate = json["scheduled_date"];
    scheduledTime = json["scheduled_time"];
    duration = json["duration"];
    language = json["language"];
    website = json["website"];
    createdDate = json["created_date"];
    updatedDate = json["updated_date"];
    imagePath = json["image_path"];
    isDeleted = json["is_deleted"];
    status = json["status"];
    meetingLink = json["meeting_link"];
    meetingId = json["meeting_id"];
    meetingPassword = json["meeting_password"];
    nature = json["nature"];
    shareLink = json["share_link"];
    audienceSize = json["audience_size"];
    featured = json["featured"];
    featuredNote = json["featured_note"];
    imagePathMedium = json["image_path_medium"];
    imagePathSmall = json["image_path_small"];
    price = json["price"];
    masterEventId = json["master_event_id"];
    scheduledEndDate = json["scheduled_end_date"];
    registerStartDate = json["register_start_date"];
    registerEndDate = json["register_end_date"];
    displayStartDate = json["display_start_date"];
    displayEndDate = json["display_end_date"];
    logoCast = json["logo_cast"];
    featuredStartDate = json["featured_start_date"];
    featuredEndDate = json["featured_end_date"];
    allowedAudience = json["allowed_audience"];
    aboutHindi = json["about_hindi"];
    aboutMarathi = json["about_marathi"];
    mediaType = json["media_type"];
    mediaUrl = json["media_url"];
    startDate = json["start_date"];
    endDate = json["end_date"];
    webinarIds = json["webinar_ids"];
    eventRegistrationType = json["event_registration_type"];
    isPaid = json["is_paid"];
    membershipRequired = json["membership_required"];
    deletedDatetime = json["deleted_datetime"];
    deletedByUserid = json["deleted_by_userid"];
    pavilionId = json["pavilion_id"];
    subcategoryIds = json["subcategory_ids"];
    eventNameMarathi = json["event_name_marathi"];
    participationCharges = json["participation_charges"];
    eventNameHindi = json["event_name_hindi"];
    eventcode = json["eventcode"];
    eventShortName = json["event_short_name"];
    detailVisitorCount = json["detail_visitor_count"];
    exhBannerImage = json["exh_banner_image"];
    staticBaseUrl = json["static_base_url"];
    emailHeaderImagePath = json["email_header_image_path"];
    invoicePrefix = json["invoice_prefix"];
    receiptPrefix = json["receipt_prefix"];
    isOffline = json["is_offline"];
    hasStalls = json["has_stalls"];
    quizFormUrl = json["quiz_form_url"];
    quizFormSubmitSummaryUrl = json["quiz_form_submit_summary_url"];
    surveyFormUrl = json["survey_form_url"];
    surveyFormSubmitSummaryUrl = json["survey_form_submit_summary_url"];
    pollFormUrl = json["poll_form_url"];
    pollFormSubmitSummaryUrl = json["poll_form_submit_summary_url"];
    videoUrl = json["video_url"];
    whatsappReminderSentUserCount = json["whatsapp_reminder_sent_user_count"];
    eventCalenderImage = json["event_calender_image"];
    imageMaxColor = json["image_max_color"];
    categoryIds = json["category_ids"];
    rescheduledImageUrl = json["rescheduled_image_url"];
    originalMediaUrl = json["original_media_url"];
    catalogueStartDate = json["catalogue_start_date"];
    catalogueEndDate = json["catalogue_end_date"];
    latitude = json["latitude"];
    longitude = json["longitude"];
    address = json["address"];
    mapImageUrl = json["map_image_url"];
    layoutLink = json["layout_link"];
    eventNotes = json["event_notes"];
    consecutiveSlotsLimit = json["consecutive_slots_limit"];
    maxSlotsPerDayLimit = json["max_slots_per_day_limit"];
    aboutKannada = json["about_kannada"];
    aboutGujarati = json["about_gujarati"];
    aboutTelugu = json["about_telugu"];
    aboutTamil = json["about_tamil"];
    aboutPunjabi = json["about_punjabi"];
    aboutBengali = json["about_bengali"];
    aboutMalayalam = json["about_malayalam"];
    aboutOriya = json["about_oriya"];
    addressMarathi = json["address_marathi"];
    addressHindi = json["address_hindi"];
    addressKannada = json["address_kannada"];
    addressGujarati = json["address_gujarati"];
    addressTelugu = json["address_telugu"];
    addressTamil = json["address_tamil"];
    addressPunjabi = json["address_punjabi"];
    addressBengali = json["address_bengali"];
    addressMalayalam = json["address_malayalam"];
    addressOriya = json["address_oriya"];
    emailFooterImagePath = json["email_footer_image_path"];
    emailRegards = json["email_regards"];
    allowToAddHistoryAfterTicketAssign =
        json["allow_to_add_history_after_ticket_assign"];
    isDigital = json["is_digital"];
    eventBrochureLink = json["event_brochure_link"];
    eventDashboardLogoWhite = json["event_dashboard_logo_white"];
    eventDashboardLogoColor = json["event_dashboard_logo_color"];
    paymentFlowLogoWhite = json["payment_flow_logo_white"];
    ticketShortlinkPrefix = json["ticket_shortlink_prefix"];
    syncLayoutStand = json["sync_layout_stand"];
    registeredCount = json["registered_count"];
    attendeeCount = json["attendee_count"];
    addonCount = json["addon_count"];
    imageBigthumbUrl = json["image_bigthumb_url"];
    eventOrder = json["event_order"];
    callBackId = json["call_back_id"];
    callbackCount = json["callback_count"];
    imageSmallthumbUrl = json["image_smallthumb_url"];
    organisationName = json["organisation_name"];
    firstName = json["first_name"];
    lastName = json["last_name"];
    brandname = json["brandname"];
    mobile = json["mobile"];
    inEvent = json["in_event"];
    if (json['addons'] != null) {
      addons = <Addons>[];
      json['addons'].forEach((v) {
        addons!.add(Addons.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['type'] = type;
    data['title'] = title;
    data['about'] = about;
    data['scheduled_date'] = scheduledDate;
    data['scheduled_time'] = scheduledTime;
    data['duration'] = duration;
    data['language'] = language;
    data['website'] = website;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['image_path'] = imagePath;
    data['is_deleted'] = isDeleted;
    data['status'] = status;
    data['meeting_link'] = meetingLink;
    data['meeting_id'] = meetingId;
    data['meeting_password'] = meetingPassword;
    data['nature'] = nature;
    data['share_link'] = shareLink;
    data['audience_size'] = audienceSize;
    data['featured'] = featured;
    data['featured_note'] = featuredNote;
    data['image_path_medium'] = imagePathMedium;
    data['image_path_small'] = imagePathSmall;
    data['price'] = price;
    data['master_event_id'] = masterEventId;
    data['scheduled_end_date'] = scheduledEndDate;
    data['register_start_date'] = registerStartDate;
    data['register_end_date'] = registerEndDate;
    data['display_start_date'] = displayStartDate;
    data['display_end_date'] = displayEndDate;
    data['logo_cast'] = logoCast;
    data['featured_start_date'] = featuredStartDate;
    data['featured_end_date'] = featuredEndDate;
    data['allowed_audience'] = allowedAudience;
    data['about_hindi'] = aboutHindi;
    data['about_marathi'] = aboutMarathi;
    data['media_type'] = mediaType;
    data['media_url'] = mediaUrl;
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    data['webinar_ids'] = webinarIds;
    data['event_registration_type'] = eventRegistrationType;
    data['is_paid'] = isPaid;
    data['membership_required'] = membershipRequired;
    data['deleted_datetime'] = deletedDatetime;
    data['deleted_by_userid'] = deletedByUserid;
    data['pavilion_id'] = pavilionId;
    data['subcategory_ids'] = subcategoryIds;
    data['event_name_marathi'] = eventNameMarathi;
    data['participation_charges'] = participationCharges;
    data['event_name_hindi'] = eventNameHindi;
    data['eventcode'] = eventcode;
    data['event_short_name'] = eventShortName;
    data['detail_visitor_count'] = detailVisitorCount;
    data['exh_banner_image'] = exhBannerImage;
    data['static_base_url'] = staticBaseUrl;
    data['email_header_image_path'] = emailHeaderImagePath;
    data['invoice_prefix'] = invoicePrefix;
    data['receipt_prefix'] = receiptPrefix;
    data['is_offline'] = isOffline;
    data['has_stalls'] = hasStalls;
    data['quiz_form_url'] = quizFormUrl;
    data['quiz_form_submit_summary_url'] = quizFormSubmitSummaryUrl;
    data['survey_form_url'] = surveyFormUrl;
    data['survey_form_submit_summary_url'] = surveyFormSubmitSummaryUrl;
    data['poll_form_url'] = pollFormUrl;
    data['poll_form_submit_summary_url'] = pollFormSubmitSummaryUrl;
    data['video_url'] = videoUrl;
    data['whatsapp_reminder_sent_user_count'] = whatsappReminderSentUserCount;
    data['event_calender_image'] = eventCalenderImage;
    data['image_max_color'] = imageMaxColor;
    data['category_ids'] = categoryIds;
    data['rescheduled_image_url'] = rescheduledImageUrl;
    data['original_media_url'] = originalMediaUrl;
    data['catalogue_start_date'] = catalogueStartDate;
    data['catalogue_end_date'] = catalogueEndDate;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['address'] = address;
    data['map_image_url'] = mapImageUrl;
    data['layout_link'] = layoutLink;
    data['event_notes'] = eventNotes;
    data['consecutive_slots_limit'] = consecutiveSlotsLimit;
    data['max_slots_per_day_limit'] = maxSlotsPerDayLimit;
    data['about_kannada'] = aboutKannada;
    data['about_gujarati'] = aboutGujarati;
    data['about_telugu'] = aboutTelugu;
    data['about_tamil'] = aboutTamil;
    data['about_punjabi'] = aboutPunjabi;
    data['about_bengali'] = aboutBengali;
    data['about_malayalam'] = aboutMalayalam;
    data['about_oriya'] = aboutOriya;
    data['address_marathi'] = addressMarathi;
    data['address_hindi'] = addressHindi;
    data['address_kannada'] = addressKannada;
    data['address_gujarati'] = addressGujarati;
    data['address_telugu'] = addressTelugu;
    data['address_tamil'] = addressTamil;
    data['address_punjabi'] = addressPunjabi;
    data['address_bengali'] = addressBengali;
    data['address_malayalam'] = addressMalayalam;
    data['address_oriya'] = addressOriya;
    data['email_footer_image_path'] = emailFooterImagePath;
    data['email_regards'] = emailRegards;
    data['allow_to_add_history_after_ticket_assign'] =
        allowToAddHistoryAfterTicketAssign;
    data['is_digital'] = isDigital;
    data['event_brochure_link'] = eventBrochureLink;
    data['event_dashboard_logo_white'] = eventDashboardLogoWhite;
    data['event_dashboard_logo_color'] = eventDashboardLogoColor;
    data['payment_flow_logo_white'] = paymentFlowLogoWhite;
    data['ticket_shortlink_prefix'] = ticketShortlinkPrefix;
    data['sync_layout_stand'] = syncLayoutStand;
    data['registered_count'] = registeredCount;
    data['attendee_count'] = attendeeCount;
    data['addon_count'] = addonCount;
    data['image_bigthumb_url'] = imageBigthumbUrl;
    data['event_order'] = eventOrder;
    data['call_back_id'] = callBackId;
    data['callback_count'] = callbackCount;
    data['image_smallthumb_url'] = imageSmallthumbUrl;
    data['organisation_name'] = organisationName;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['brandname'] = brandname;
    data['mobile'] = mobile;
    data['in_event'] = inEvent;
    if (addons != null) {
      data['addons'] = addons!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class Addons {
  int? id;
  int? addonMasterId;
  String? name;

  Addons({this.id, this.addonMasterId, this.name});

  Addons.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    addonMasterId = json['addon_master_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['addon_master_id'] = addonMasterId;
    data['name'] = name;
    return data;
  }
}
