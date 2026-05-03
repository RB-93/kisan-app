class EventDetailsResponse {
  String? responseCode;
  String? message;
  String? success;
  Data? data;
  int? count;
  int? timeInMillis;

  EventDetailsResponse({
    this.responseCode,
    this.message,
    this.success,
    this.data,
    this.count,
    this.timeInMillis,
  });

  EventDetailsResponse.fromJson(Map<String, dynamic> json) {
    responseCode = json['response_code'];
    message = json['message'];
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    count = json['count'];
    timeInMillis = json['timeInMillis'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['response_code'] = responseCode;
    data['message'] = message;
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['count'] = count;
    data['timeInMillis'] = timeInMillis;
    return data;
  }
}

class Data {
  List<EventDetails>? eventDetails;
  List<EventRegisterTypes>? eventRegisterTypes;
  List<EventDays>? eventDays;
  List<EventRegistrationFields>? eventRegistrationFields;
  List<dynamic>? webinars;
  List<dynamic>? pavilions;
  List<dynamic>? subcategories;
  List<HostInfo>? hostInfo;
  List<CohostInfo>? cohostInfo;
  List<SponserInfo>? sponserInfo;
  List<SupportedbyInfo>? supportedbyInfo;
  int? isAddedToCalender;
  EventMyTickets? eventMyTickets;

  Data({
    this.eventDetails,
    this.eventRegisterTypes,
    this.eventDays,
    this.eventRegistrationFields,
    this.webinars,
    this.pavilions,
    this.subcategories,
    this.hostInfo,
    this.cohostInfo,
    this.sponserInfo,
    this.supportedbyInfo,
    this.isAddedToCalender,
    this.eventMyTickets,
  });

  Data.fromJson(Map<String, dynamic> json) {
    if (json['event_details'] != null) {
      eventDetails = <EventDetails>[];
      json['event_details'].forEach((v) {
        eventDetails!.add(EventDetails.fromJson(v));
      });
    }
    if (json['event_register_types'] != null) {
      eventRegisterTypes = <EventRegisterTypes>[];
      json['event_register_types'].forEach((v) {
        eventRegisterTypes!.add(EventRegisterTypes.fromJson(v));
      });
    }
    if (json['event_days'] != null) {
      eventDays = <EventDays>[];
      json['event_days'].forEach((v) {
        eventDays!.add(EventDays.fromJson(v));
      });
    }
    if (json['event_registration_fields'] != null) {
      eventRegistrationFields = <EventRegistrationFields>[];
      json['event_registration_fields'].forEach((v) {
        eventRegistrationFields!.add(EventRegistrationFields.fromJson(v));
      });
    }

    webinars = null;
    pavilions = null;
    subcategories = null;

    if (json['host_info'] != null) {
      hostInfo = <HostInfo>[];
      json['host_info'].forEach((v) {
        hostInfo!.add(HostInfo.fromJson(v));
      });
    }
    if (json['cohost_info'] != null) {
      cohostInfo = <CohostInfo>[];
      json['cohost_info'].forEach((v) {
        cohostInfo!.add(CohostInfo.fromJson(v));
      });
    }
    if (json['sponser_info'] != null) {
      sponserInfo = <SponserInfo>[];
      json['sponser_info'].forEach((v) {
        sponserInfo!.add(SponserInfo.fromJson(v));
      });
    }
    if (json['supportedby_info'] != null) {
      supportedbyInfo = <SupportedbyInfo>[];
      json['supportedby_info'].forEach((v) {
        supportedbyInfo!.add(SupportedbyInfo.fromJson(v));
      });
    }
    isAddedToCalender = json['is_added_to_calender'];
    eventMyTickets = json['event_my_tickets'] != null
        ? EventMyTickets.fromJson(json['event_my_tickets'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (eventDetails != null) {
      data['event_details'] = eventDetails!.map((v) => v.toJson()).toList();
    }
    if (eventRegisterTypes != null) {
      data['event_register_types'] =
          eventRegisterTypes!.map((v) => v.toJson()).toList();
    }
    if (eventDays != null) {
      data['event_days'] = eventDays!.map((v) => v.toJson()).toList();
    }
    if (eventRegistrationFields != null) {
      data['event_registration_fields'] =
          eventRegistrationFields!.map((v) => v.toJson()).toList();
    }
    if (webinars != null) {
      data['webinars'] = webinars!.map((v) => v.toJson()).toList();
    }
    if (pavilions != null) {
      data['pavilions'] = pavilions!.map((v) => v.toJson()).toList();
    }
    if (subcategories != null) {
      data['subcategories'] = subcategories;
    }
    if (hostInfo != null) {
      data['host_info'] = hostInfo!.map((v) => v.toJson()).toList();
    }
    if (cohostInfo != null) {
      data['cohost_info'] = cohostInfo!.map((v) => v.toJson()).toList();
    }
    if (sponserInfo != null) {
      data['sponser_info'] = sponserInfo!.map((v) => v.toJson()).toList();
    }
    if (supportedbyInfo != null) {
      data['supportedby_info'] =
          supportedbyInfo!.map((v) => v.toJson()).toList();
    }
    data['is_added_to_calender'] = isAddedToCalender;
    if (eventMyTickets != null) {
      data['event_my_tickets'] = eventMyTickets!.toJson();
    }
    return data;
  }
}

class EventDetails {
  bool? allowMeetingRequest;
  bool? allowMitraRegister;
  bool? allowPreRegister;
  dynamic arrivedVisitorCountColumn;
  dynamic arrivedVisitorsMapDataJsonLink;
  int? assignTicketAfterPayment;
  dynamic assignTicketDeeplinkPrefix;
  bool? createUserForOnsiteVisitor;
  String? displayEndDate;
  String? displayStartDate;
  String? emailDate;
  String? emailName;
  String? emailVenue;
  bool? eventDaysActive;
  dynamic eventHostCity;
  dynamic eventHostState;
  int? eventId;
  String? eventInvoiceState;
  String? eventOrgInvoiceAddress;
  String? eventOrgInvoiceName;
  String? eventPrimaryColor;
  String? eventSecondaryColor;
  String? eventcode;
  dynamic exhInviteDeeplink;
  String? gstin;
  dynamic invitationPrefix;
  String? inviteMembershipEndDatetime;
  bool? isFreePreRegister;
  bool? isPaidPreRegister;
  dynamic maxCouponCodeLimit;
  dynamic maxMeetingRequestCount;
  dynamic meetingRequestField5;
  dynamic minPaidTktCntMitra;
  dynamic mitraDashboardLink;
  dynamic mitraTags;
  String? pan;
  dynamic razorpayKey;
  dynamic razorpaySecretKey;
  dynamic regVisitorCountColumn;
  dynamic registerVisitorOccupations;
  dynamic registeredVisitorsMapDataJsonLink;
  String? registrationEndDate;
  String? registrationStartDate;
  String? sac;
  String? smsDate;
  String? smsTitle;
  String? smsVenue;
  dynamic useMitraCouponLongLinkPrefix;
  dynamic useMitraCouponShortLinkPrefix;
  dynamic visitorAppLink;
  String? whatsappNotificationImageUrl;
  dynamic appLandingLogo;
  dynamic appDetailsLogo;
  String? appTicketLogo;
  String? visitorRegisterTcLink;
  bool? sendVisitorPreRegisterEmail;
  bool? sendVisitorPreRegisterSms;
  bool? sendVisitorPreRegisterWhatsapp;
  dynamic visitorSupportContactEmail;
  dynamic visitorSupportContactPhone;
  dynamic visitorPreRegisterAdminEmails;
  String? about;
  dynamic aboutBengali;
  dynamic aboutGujarati;
  String? aboutHindi;
  dynamic aboutKannada;
  dynamic aboutMalayalam;
  String? aboutMarathi;
  dynamic aboutOriya;
  dynamic aboutPunjabi;
  dynamic aboutTamil;
  dynamic aboutTelugu;
  String? address;
  dynamic addressBengali;
  dynamic addressGujarati;
  dynamic addressHindi;
  dynamic addressKannada;
  dynamic addressMalayalam;
  dynamic addressMarathi;
  dynamic addressOriya;
  dynamic addressPunjabi;
  dynamic addressTamil;
  dynamic addressTelugu;
  bool? allowToAddHistoryAfterTicketAssign;
  String? catalogueEndDate;
  String? catalogueStartDate;
  dynamic categoryIds;
  String? createdDate;
  dynamic duration;
  String? emailFooterImagePath;
  String? emailHeaderImagePath;
  String? emailRegards;
  String? endDate;
  dynamic eventBrochureLink;
  String? eventCalenderImage;
  String? eventDashboardLogoColor;
  String? eventDashboardLogoWhite;
  String? eventNameHindi;
  String? eventNameMarathi;
  String? eventNotes;
  dynamic eventRegistrationType;
  dynamic eventShortName;
  String? exhBannerImage;
  int? featured;
  dynamic featuredEndDate;
  dynamic featuredNote;
  dynamic featuredStartDate;
  bool? hasStalls;
  String? imageMaxColor;
  String? imagePath;
  String? imagePathMedium;
  String? imagePathSmall;
  dynamic invoicePrefix;
  bool? isDigital;
  bool? isOffline;
  dynamic isPaid;
  dynamic language;
  String? latitude;
  String? layoutLink;
  String? longitude;
  String? mapImageUrl;
  dynamic masterEventId;
  String? mediaType;
  String? mediaUrl;
  dynamic meetingId;
  dynamic meetingLink;
  dynamic meetingPassword;
  dynamic membershipRequired;
  bool? nature;
  dynamic originalMediaUrl;
  dynamic pavilionId;
  dynamic receiptPrefix;
  dynamic rescheduledImageUrl;
  String? scheduledDate;
  dynamic scheduledEndDate;
  String? scheduledTime;
  String? shareLink;
  String? startDate;
  String? staticBaseUrl;
  String? status;
  dynamic subcategoryIds;
  dynamic ticketShortlinkPrefix;
  String? title;
  String? type;
  int? userId;
  String? videoUrl;
  String? webinarIds;
  dynamic website;
  bool? emailRequiredVisitorSignUp;
  bool? allowOrgSendGuestInvitation;
  bool? allowOrgSendTeamInvitation;
  bool? allowConnectSendGuestInvitation;
  bool? allowConnectSendTeamInvitation;
  bool? allowConnectBuyExtraItems;
  bool? allowConnectScanVisitorBadges;
  String? eventStatus;
  bool? allowExhibitorRegister;
  bool? showExhibitor;
  bool? allowConnectFarmerRegister;
  int? allowToRegister;
  bool? allowEditFasciaName;
  int? allowIssueGatePass;

  EventDetails({
    this.allowMeetingRequest,
    this.allowMitraRegister,
    this.allowPreRegister,
    this.arrivedVisitorCountColumn,
    this.arrivedVisitorsMapDataJsonLink,
    this.assignTicketAfterPayment,
    this.assignTicketDeeplinkPrefix,
    this.createUserForOnsiteVisitor,
    this.displayEndDate,
    this.displayStartDate,
    this.emailDate,
    this.emailName,
    this.emailVenue,
    this.eventDaysActive,
    this.eventHostCity,
    this.eventHostState,
    this.eventId,
    this.eventInvoiceState,
    this.eventOrgInvoiceAddress,
    this.eventOrgInvoiceName,
    this.eventPrimaryColor,
    this.eventSecondaryColor,
    this.eventcode,
    this.exhInviteDeeplink,
    this.gstin,
    this.invitationPrefix,
    this.inviteMembershipEndDatetime,
    this.isFreePreRegister,
    this.isPaidPreRegister,
    this.maxCouponCodeLimit,
    this.maxMeetingRequestCount,
    this.meetingRequestField5,
    this.minPaidTktCntMitra,
    this.mitraDashboardLink,
    this.mitraTags,
    this.pan,
    this.razorpayKey,
    this.razorpaySecretKey,
    this.regVisitorCountColumn,
    this.registerVisitorOccupations,
    this.registeredVisitorsMapDataJsonLink,
    this.registrationEndDate,
    this.registrationStartDate,
    this.sac,
    this.smsDate,
    this.smsTitle,
    this.smsVenue,
    this.useMitraCouponLongLinkPrefix,
    this.useMitraCouponShortLinkPrefix,
    this.visitorAppLink,
    this.whatsappNotificationImageUrl,
    this.appLandingLogo,
    this.appDetailsLogo,
    this.appTicketLogo,
    this.visitorRegisterTcLink,
    this.sendVisitorPreRegisterEmail,
    this.sendVisitorPreRegisterSms,
    this.sendVisitorPreRegisterWhatsapp,
    this.visitorSupportContactEmail,
    this.visitorSupportContactPhone,
    this.visitorPreRegisterAdminEmails,
    this.about,
    this.aboutBengali,
    this.aboutGujarati,
    this.aboutHindi,
    this.aboutKannada,
    this.aboutMalayalam,
    this.aboutMarathi,
    this.aboutOriya,
    this.aboutPunjabi,
    this.aboutTamil,
    this.aboutTelugu,
    this.address,
    this.addressBengali,
    this.addressGujarati,
    this.addressHindi,
    this.addressKannada,
    this.addressMalayalam,
    this.addressMarathi,
    this.addressOriya,
    this.addressPunjabi,
    this.addressTamil,
    this.addressTelugu,
    this.allowToAddHistoryAfterTicketAssign,
    this.catalogueEndDate,
    this.catalogueStartDate,
    this.categoryIds,
    this.createdDate,
    this.duration,
    this.emailFooterImagePath,
    this.emailHeaderImagePath,
    this.emailRegards,
    this.endDate,
    this.eventBrochureLink,
    this.eventCalenderImage,
    this.eventDashboardLogoColor,
    this.eventDashboardLogoWhite,
    this.eventNameHindi,
    this.eventNameMarathi,
    this.eventNotes,
    this.eventRegistrationType,
    this.eventShortName,
    this.exhBannerImage,
    this.featured,
    this.featuredEndDate,
    this.featuredNote,
    this.featuredStartDate,
    this.hasStalls,
    this.imageMaxColor,
    this.imagePath,
    this.imagePathMedium,
    this.imagePathSmall,
    this.invoicePrefix,
    this.isDigital,
    this.isOffline,
    this.isPaid,
    this.language,
    this.latitude,
    this.layoutLink,
    this.longitude,
    this.mapImageUrl,
    this.masterEventId,
    this.mediaType,
    this.mediaUrl,
    this.meetingId,
    this.meetingLink,
    this.meetingPassword,
    this.membershipRequired,
    this.nature,
    this.originalMediaUrl,
    this.pavilionId,
    this.receiptPrefix,
    this.rescheduledImageUrl,
    this.scheduledDate,
    this.scheduledEndDate,
    this.scheduledTime,
    this.shareLink,
    this.startDate,
    this.staticBaseUrl,
    this.status,
    this.subcategoryIds,
    this.ticketShortlinkPrefix,
    this.title,
    this.type,
    this.userId,
    this.videoUrl,
    this.webinarIds,
    this.website,
    this.emailRequiredVisitorSignUp,
    this.allowOrgSendGuestInvitation,
    this.allowOrgSendTeamInvitation,
    this.allowConnectSendGuestInvitation,
    this.allowConnectSendTeamInvitation,
    this.allowConnectBuyExtraItems,
    this.allowConnectScanVisitorBadges,
    this.eventStatus,
    this.allowExhibitorRegister,
    this.showExhibitor,
    this.allowConnectFarmerRegister,
    this.allowToRegister,
    this.allowEditFasciaName,
    this.allowIssueGatePass,
  });

  EventDetails.fromJson(Map<String, dynamic> json) {
    allowMeetingRequest = json['allow_meeting_request'];
    allowMitraRegister = json['allow_mitra_register'];
    allowPreRegister = json['allow_pre_register'];
    arrivedVisitorCountColumn = json['arrived_visitor_count_column'];
    arrivedVisitorsMapDataJsonLink =
        json['arrived_visitors_map_data_json_link'];
    assignTicketAfterPayment = json['assign_ticket_after_payment'];
    assignTicketDeeplinkPrefix = json['assign_ticket_deeplink_prefix'];
    createUserForOnsiteVisitor = json['create_user_for_onsite_visitor'];
    displayEndDate = json['display_end_date'];
    displayStartDate = json['display_start_date'];
    emailDate = json['email_date'];
    emailName = json['email_name'];
    emailVenue = json['email_venue'];
    eventDaysActive = json['event_days_active'];
    eventHostCity = json['event_host_city'];
    eventHostState = json['event_host_state'];
    eventId = json['event_id'];
    eventInvoiceState = json['event_invoice_state'];
    eventOrgInvoiceAddress = json['event_org_invoice_address'];
    eventOrgInvoiceName = json['event_org_invoice_name'];
    eventPrimaryColor = json['event_primary_color'];
    eventSecondaryColor = json['event_secondary_color'];
    eventcode = json['eventcode'];
    exhInviteDeeplink = json['exh_invite_deeplink'];
    gstin = json['gstin'];
    invitationPrefix = json['invitation_prefix'];
    inviteMembershipEndDatetime = json['invite_membership_end_datetime'];
    isFreePreRegister = json['is_free_pre_register'];
    isPaidPreRegister = json['is_paid_pre_register'];
    maxCouponCodeLimit = json['max_coupon_code_limit'];
    maxMeetingRequestCount = json['max_meeting_request_count'];
    meetingRequestField5 = json['meeting_request_field5'];
    minPaidTktCntMitra = json['min_paid_tkt_cnt_mitra'];
    mitraDashboardLink = json['mitra_dashboard_link'];
    mitraTags = json['mitra_tags'];
    pan = json['pan'];
    razorpayKey = json['razorpay_key'];
    razorpaySecretKey = json['razorpay_secret_key'];
    regVisitorCountColumn = json['reg_visitor_count_column'];
    registerVisitorOccupations = json['register_visitor_occupations'];
    registeredVisitorsMapDataJsonLink =
        json['registered_visitors_map_data_json_link'];
    registrationEndDate = json['registration_end_date'];
    registrationStartDate = json['registration_start_date'];
    sac = json['sac'];
    smsDate = json['sms_date'];
    smsTitle = json['sms_title'];
    smsVenue = json['sms_venue'];
    useMitraCouponLongLinkPrefix = json['use_mitra_coupon_long_link_prefix'];
    useMitraCouponShortLinkPrefix = json['use_mitra_coupon_short_link_prefix'];
    visitorAppLink = json['visitor_app_link'];
    whatsappNotificationImageUrl = json['whatsapp_notification_image_url'];
    appLandingLogo = json['app_landing_logo'];
    appDetailsLogo = json['app_details_logo'];
    appTicketLogo = json['app_ticket_logo'];
    visitorRegisterTcLink = json['visitor_register_tc_link'];
    sendVisitorPreRegisterEmail = json['send_visitor_pre_register_email'];
    sendVisitorPreRegisterSms = json['send_visitor_pre_register_sms'];
    sendVisitorPreRegisterWhatsapp = json['send_visitor_pre_register_whatsapp'];
    visitorSupportContactEmail = json['visitor_support_contact_email'];
    visitorSupportContactPhone = json['visitor_support_contact_phone'];
    visitorPreRegisterAdminEmails = json['visitor_pre_register_admin_emails'];
    about = json['about'];
    aboutBengali = json['about_bengali'];
    aboutGujarati = json['about_gujarati'];
    aboutHindi = json['about_hindi'];
    aboutKannada = json['about_kannada'];
    aboutMalayalam = json['about_malayalam'];
    aboutMarathi = json['about_marathi'];
    aboutOriya = json['about_oriya'];
    aboutPunjabi = json['about_punjabi'];
    aboutTamil = json['about_tamil'];
    aboutTelugu = json['about_telugu'];
    address = json['address'];
    addressBengali = json['address_bengali'];
    addressGujarati = json['address_gujarati'];
    addressHindi = json['address_hindi'];
    addressKannada = json['address_kannada'];
    addressMalayalam = json['address_malayalam'];
    addressMarathi = json['address_marathi'];
    addressOriya = json['address_oriya'];
    addressPunjabi = json['address_punjabi'];
    addressTamil = json['address_tamil'];
    addressTelugu = json['address_telugu'];
    allowToAddHistoryAfterTicketAssign =
        json['allow_to_add_history_after_ticket_assign'];
    catalogueEndDate = json['catalogue_end_date'];
    catalogueStartDate = json['catalogue_start_date'];
    categoryIds = json['category_ids'];
    createdDate = json['created_date'];
    duration = json['duration'];
    emailFooterImagePath = json['email_footer_image_path'];
    emailHeaderImagePath = json['email_header_image_path'];
    emailRegards = json['email_regards'];
    endDate = json['end_date'];
    eventBrochureLink = json['event_brochure_link'];
    eventCalenderImage = json['event_calender_image'];
    eventDashboardLogoColor = json['event_dashboard_logo_color'];
    eventDashboardLogoWhite = json['event_dashboard_logo_white'];
    eventNameHindi = json['event_name_hindi'];
    eventNameMarathi = json['event_name_marathi'];
    eventNotes = json['event_notes'];
    eventRegistrationType = json['event_registration_type'];
    eventShortName = json['event_short_name'];
    exhBannerImage = json['exh_banner_image'];
    featured = json['featured'];
    featuredEndDate = json['featured_end_date'];
    featuredNote = json['featured_note'];
    featuredStartDate = json['featured_start_date'];
    hasStalls = json['has_stalls'];
    imageMaxColor = json['image_max_color'];
    imagePath = json['image_path'];
    imagePathMedium = json['image_path_medium'];
    imagePathSmall = json['image_path_small'];
    invoicePrefix = json['invoice_prefix'];
    isDigital = json['is_digital'];
    isOffline = json['is_offline'];
    isPaid = json['is_paid'];
    language = json['language'];
    latitude = json['latitude'];
    layoutLink = json['layout_link'];
    longitude = json['longitude'];
    mapImageUrl = json['map_image_url'];
    masterEventId = json['master_event_id'];
    mediaType = json['media_type'];
    mediaUrl = json['media_url'];
    meetingId = json['meeting_id'];
    meetingLink = json['meeting_link'];
    meetingPassword = json['meeting_password'];
    membershipRequired = json['membership_required'];
    nature = json['nature'];
    originalMediaUrl = json['original_media_url'];
    pavilionId = json['pavilion_id'];
    receiptPrefix = json['receipt_prefix'];
    rescheduledImageUrl = json['rescheduled_image_url'];
    scheduledDate = json['scheduled_date'];
    scheduledEndDate = json['scheduled_end_date'];
    scheduledTime = json['scheduled_time'];
    shareLink = json['share_link'];
    startDate = json['start_date'];
    staticBaseUrl = json['static_base_url'];
    status = json['status'];
    subcategoryIds = json['subcategory_ids'];
    ticketShortlinkPrefix = json['ticket_shortlink_prefix'];
    title = json['title'];
    type = json['type'];
    userId = json['user_id'];
    videoUrl = json['video_url'];
    webinarIds = json['webinar_ids'];
    website = json['website'];
    emailRequiredVisitorSignUp = json['email_required_visitor_sign_up'];
    allowOrgSendGuestInvitation = json['allow_org_send_guest_invitation'];
    allowOrgSendTeamInvitation = json['allow_org_send_team_invitation'];
    allowConnectSendGuestInvitation =
        json['allow_connect_send_guest_invitation'];
    allowConnectSendTeamInvitation = json['allow_connect_send_team_invitation'];
    allowConnectBuyExtraItems = json['allow_connect_buy_extra_items'];
    allowConnectScanVisitorBadges = json['allow_connect_scan_visitor_badges'];
    eventStatus = json['event_status'];
    allowExhibitorRegister = json['allow_exhibitor_register'];
    showExhibitor = json['show_exhibitor'];
    allowConnectFarmerRegister = json['allow_connect_farmer_register'];
    allowToRegister = json['allow_to_register'];
    allowEditFasciaName = json['allow_edit_fascia_name'];
    allowIssueGatePass = json['allow_issue_gate_pass'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['allow_meeting_request'] = allowMeetingRequest;
    data['allow_mitra_register'] = allowMitraRegister;
    data['allow_pre_register'] = allowPreRegister;
    data['arrived_visitor_count_column'] = arrivedVisitorCountColumn;
    data['arrived_visitors_map_data_json_link'] =
        arrivedVisitorsMapDataJsonLink;
    data['assign_ticket_after_payment'] = assignTicketAfterPayment;
    data['assign_ticket_deeplink_prefix'] = assignTicketDeeplinkPrefix;
    data['create_user_for_onsite_visitor'] = createUserForOnsiteVisitor;
    data['display_end_date'] = displayEndDate;
    data['display_start_date'] = displayStartDate;
    data['email_date'] = emailDate;
    data['email_name'] = emailName;
    data['email_venue'] = emailVenue;
    data['event_days_active'] = eventDaysActive;
    data['event_host_city'] = eventHostCity;
    data['event_host_state'] = eventHostState;
    data['event_id'] = eventId;
    data['event_invoice_state'] = eventInvoiceState;
    data['event_org_invoice_address'] = eventOrgInvoiceAddress;
    data['event_org_invoice_name'] = eventOrgInvoiceName;
    data['event_primary_color'] = eventPrimaryColor;
    data['event_secondary_color'] = eventSecondaryColor;
    data['eventcode'] = eventcode;
    data['exh_invite_deeplink'] = exhInviteDeeplink;
    data['gstin'] = gstin;
    data['invitation_prefix'] = invitationPrefix;
    data['invite_membership_end_datetime'] = inviteMembershipEndDatetime;
    data['is_free_pre_register'] = isFreePreRegister;
    data['is_paid_pre_register'] = isPaidPreRegister;
    data['max_coupon_code_limit'] = maxCouponCodeLimit;
    data['max_meeting_request_count'] = maxMeetingRequestCount;
    data['meeting_request_field5'] = meetingRequestField5;
    data['min_paid_tkt_cnt_mitra'] = minPaidTktCntMitra;
    data['mitra_dashboard_link'] = mitraDashboardLink;
    data['mitra_tags'] = mitraTags;
    data['pan'] = pan;
    data['razorpay_key'] = razorpayKey;
    data['razorpay_secret_key'] = razorpaySecretKey;
    data['reg_visitor_count_column'] = regVisitorCountColumn;
    data['register_visitor_occupations'] = registerVisitorOccupations;
    data['registered_visitors_map_data_json_link'] =
        registeredVisitorsMapDataJsonLink;
    data['registration_end_date'] = registrationEndDate;
    data['registration_start_date'] = registrationStartDate;
    data['sac'] = sac;
    data['sms_date'] = smsDate;
    data['sms_title'] = smsTitle;
    data['sms_venue'] = smsVenue;
    data['use_mitra_coupon_long_link_prefix'] = useMitraCouponLongLinkPrefix;
    data['use_mitra_coupon_short_link_prefix'] = useMitraCouponShortLinkPrefix;
    data['visitor_app_link'] = visitorAppLink;
    data['whatsapp_notification_image_url'] = whatsappNotificationImageUrl;
    data['app_landing_logo'] = appLandingLogo;
    data['app_details_logo'] = appDetailsLogo;
    data['app_ticket_logo'] = appTicketLogo;
    data['visitor_register_tc_link'] = visitorRegisterTcLink;
    data['send_visitor_pre_register_email'] = sendVisitorPreRegisterEmail;
    data['send_visitor_pre_register_sms'] = sendVisitorPreRegisterSms;
    data['send_visitor_pre_register_whatsapp'] = sendVisitorPreRegisterWhatsapp;
    data['visitor_support_contact_email'] = visitorSupportContactEmail;
    data['visitor_support_contact_phone'] = visitorSupportContactPhone;
    data['visitor_pre_register_admin_emails'] = visitorPreRegisterAdminEmails;
    data['about'] = about;
    data['about_bengali'] = aboutBengali;
    data['about_gujarati'] = aboutGujarati;
    data['about_hindi'] = aboutHindi;
    data['about_kannada'] = aboutKannada;
    data['about_malayalam'] = aboutMalayalam;
    data['about_marathi'] = aboutMarathi;
    data['about_oriya'] = aboutOriya;
    data['about_punjabi'] = aboutPunjabi;
    data['about_tamil'] = aboutTamil;
    data['about_telugu'] = aboutTelugu;
    data['address'] = address;
    data['address_bengali'] = addressBengali;
    data['address_gujarati'] = addressGujarati;
    data['address_hindi'] = addressHindi;
    data['address_kannada'] = addressKannada;
    data['address_malayalam'] = addressMalayalam;
    data['address_marathi'] = addressMarathi;
    data['address_oriya'] = addressOriya;
    data['address_punjabi'] = addressPunjabi;
    data['address_tamil'] = addressTamil;
    data['address_telugu'] = addressTelugu;
    data['allow_to_add_history_after_ticket_assign'] =
        allowToAddHistoryAfterTicketAssign;
    data['catalogue_end_date'] = catalogueEndDate;
    data['catalogue_start_date'] = catalogueStartDate;
    data['category_ids'] = categoryIds;
    data['created_date'] = createdDate;
    data['duration'] = duration;
    data['email_footer_image_path'] = emailFooterImagePath;
    data['email_header_image_path'] = emailHeaderImagePath;
    data['email_regards'] = emailRegards;
    data['end_date'] = endDate;
    data['event_brochure_link'] = eventBrochureLink;
    data['event_calender_image'] = eventCalenderImage;
    data['event_dashboard_logo_color'] = eventDashboardLogoColor;
    data['event_dashboard_logo_white'] = eventDashboardLogoWhite;
    data['event_name_hindi'] = eventNameHindi;
    data['event_name_marathi'] = eventNameMarathi;
    data['event_notes'] = eventNotes;
    data['event_registration_type'] = eventRegistrationType;
    data['event_short_name'] = eventShortName;
    data['exh_banner_image'] = exhBannerImage;
    data['featured'] = featured;
    data['featured_end_date'] = featuredEndDate;
    data['featured_note'] = featuredNote;
    data['featured_start_date'] = featuredStartDate;
    data['has_stalls'] = hasStalls;
    data['image_max_color'] = imageMaxColor;
    data['image_path'] = imagePath;
    data['image_path_medium'] = imagePathMedium;
    data['image_path_small'] = imagePathSmall;
    data['invoice_prefix'] = invoicePrefix;
    data['is_digital'] = isDigital;
    data['is_offline'] = isOffline;
    data['is_paid'] = isPaid;
    data['language'] = language;
    data['latitude'] = latitude;
    data['layout_link'] = layoutLink;
    data['longitude'] = longitude;
    data['map_image_url'] = mapImageUrl;
    data['master_event_id'] = masterEventId;
    data['media_type'] = mediaType;
    data['media_url'] = mediaUrl;
    data['meeting_id'] = meetingId;
    data['meeting_link'] = meetingLink;
    data['meeting_password'] = meetingPassword;
    data['membership_required'] = membershipRequired;
    data['nature'] = nature;
    data['original_media_url'] = originalMediaUrl;
    data['pavilion_id'] = pavilionId;
    data['receipt_prefix'] = receiptPrefix;
    data['rescheduled_image_url'] = rescheduledImageUrl;
    data['scheduled_date'] = scheduledDate;
    data['scheduled_end_date'] = scheduledEndDate;
    data['scheduled_time'] = scheduledTime;
    data['share_link'] = shareLink;
    data['start_date'] = startDate;
    data['static_base_url'] = staticBaseUrl;
    data['status'] = status;
    data['subcategory_ids'] = subcategoryIds;
    data['ticket_shortlink_prefix'] = ticketShortlinkPrefix;
    data['title'] = title;
    data['type'] = type;
    data['user_id'] = userId;
    data['video_url'] = videoUrl;
    data['webinar_ids'] = webinarIds;
    data['website'] = website;
    data['email_required_visitor_sign_up'] = emailRequiredVisitorSignUp;
    data['allow_org_send_guest_invitation'] = allowOrgSendGuestInvitation;
    data['allow_org_send_team_invitation'] = allowOrgSendTeamInvitation;
    data['allow_connect_send_guest_invitation'] =
        allowConnectSendGuestInvitation;
    data['allow_connect_send_team_invitation'] = allowConnectSendTeamInvitation;
    data['allow_connect_buy_extra_items'] = allowConnectBuyExtraItems;
    data['allow_connect_scan_visitor_badges'] = allowConnectScanVisitorBadges;
    data['event_status'] = eventStatus;
    data['allow_exhibitor_register'] = allowExhibitorRegister;
    data['show_exhibitor'] = showExhibitor;
    data['allow_connect_farmer_register'] = allowConnectFarmerRegister;
    data['allow_to_register'] = allowToRegister;
    data['allow_edit_fascia_name'] = allowEditFasciaName;
    data['allow_issue_gate_pass'] = allowIssueGatePass;
    return data;
  }
}

class EventRegisterTypes {
  String? appDisplayName;
  String? badgeType;
  late final double basePrice;
  late final double chargesForSubscriber;
  String? code;
  String? currency;
  late final double displayPrice;
  String? entryType;
  int? eventId;
  String? forr;
  dynamic gpHolders;
  int? id;
  bool? isInvite;
  bool? isOnline;
  bool? isPreRegister;
  dynamic isSubscriptionComplementary;
  int? maxTicketForUser;
  String? name;
  dynamic smsName;
  String? primaryColor;
  String? secondaryColor;
  int? maxTicketForOrder;
  String? ticketNote;
  String? emailName;
  dynamic eventDayIds;
  String? ticketIconUrl;
  String? unassignedUserLogo;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  String? selectContactLogo;
  String? organiserEmail;
  String? registerInstructions;

  EventRegisterTypes({
    this.appDisplayName,
    this.badgeType,
    required this.basePrice,
    required this.chargesForSubscriber,
    this.code,
    this.currency,
    required this.displayPrice,
    this.entryType,
    this.eventId,
    this.forr,
    this.gpHolders,
    this.id,
    this.isInvite,
    this.isOnline,
    this.isPreRegister,
    this.isSubscriptionComplementary,
    this.maxTicketForUser,
    this.name,
    this.smsName,
    this.primaryColor,
    this.secondaryColor,
    this.maxTicketForOrder,
    this.ticketNote,
    this.emailName,
    this.eventDayIds,
    this.ticketIconUrl,
    this.unassignedUserLogo,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.selectContactLogo,
    this.organiserEmail,
    this.registerInstructions,
  });

  double get onlineDiscount {
    return displayPrice - basePrice;
  }

  int get maxTicketForTicket {
    return maxTicketForOrder!;
  }

  String get ticketImageOrIcon {
    if (mediaUrl != null) {
      return mediaUrl!;
    }
    return ticketIconUrl!;
  }

  EventRegisterTypes.fromJson(Map<String, dynamic> json) {
    appDisplayName = json['app_display_name'];
    badgeType = json['badge_type'];
    basePrice = json['base_price'];
    chargesForSubscriber = json['charges_for_subscriber'];
    code = json['code'];
    currency = json['currency'];
    displayPrice = json['display_price'];
    entryType = json['entry_type'];
    eventId = json['event_id'];
    forr = json['for'];
    gpHolders = json['gp_holders'];
    id = json['id'];
    isInvite = json['is_invite'];
    isOnline = json['is_online'];
    isPreRegister = json['is_pre_register'];
    isSubscriptionComplementary = json['is_subscription_complementary'];
    maxTicketForUser = json['max_ticket_for_user'];
    name = json['name'];
    smsName = json['sms_name'];
    primaryColor = json['primary_color'];
    secondaryColor = json['secondary_color'];
    maxTicketForOrder = json['max_ticket_for_order'];
    ticketNote = json['ticket_note'];
    emailName = json['email_name'];
    eventDayIds = json['event_day_ids'];
    ticketIconUrl = json['ticket_icon_url'];
    unassignedUserLogo = json['unassigned_user_logo'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    selectContactLogo = json['select_contact_logo'];
    organiserEmail = json['organiser_email'];
    if (json['register_instructions'] != null) {
      registerInstructions = json['register_instructions'];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['app_display_name'] = appDisplayName;
    data['badge_type'] = badgeType;
    data['base_price'] = basePrice;
    data['charges_for_subscriber'] = chargesForSubscriber;
    data['code'] = code;
    data['currency'] = currency;
    data['display_price'] = displayPrice;
    data['entry_type'] = entryType;
    data['event_id'] = eventId;
    data['for'] = forr;
    data['gp_holders'] = gpHolders;
    data['id'] = id;
    data['is_invite'] = isInvite;
    data['is_online'] = isOnline;
    data['is_pre_register'] = isPreRegister;
    data['is_subscription_complementary'] = isSubscriptionComplementary;
    data['max_ticket_for_user'] = maxTicketForUser;
    data['name'] = name;
    data['sms_name'] = smsName;
    data['primary_color'] = primaryColor;
    data['secondary_color'] = secondaryColor;
    data['max_ticket_for_order'] = maxTicketForOrder;
    data['ticket_note'] = ticketNote;
    data['email_name'] = emailName;
    data['event_day_ids'] = eventDayIds;
    data['ticket_icon_url'] = ticketIconUrl;
    data['unassigned_user_logo'] = unassignedUserLogo;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['select_contact_logo'] = selectContactLogo;
    data['organiser_email'] = organiserEmail;
    if (registerInstructions != null) {
      data['register_instructions'] = registerInstructions;
    }

    return data;
  }
}

class EventDays {
  int? id;
  int? eventId;
  String? displayDay;
  String? displayMonth;
  int? sequenceNumber;
  dynamic imageUrl;
  dynamic imageActiveUrl;
  dynamic iconUrl;
  dynamic iconActiveUrl;
  dynamic iconCode;
  dynamic iconActiveCode;
  String? eventDay;
  String? startDatetime;
  String? endDatetime;
  int? maxAssignedCount;
  int? maxIssueBadgeCount;
  int? maxBadgeHoldersInsideVenue;
  bool? isActiveForAssign;
  bool? isActiveForIssueBadge;
  String? shortcode;
  String? weekDayName;

  EventDays({
    this.id,
    this.eventId,
    this.displayDay,
    this.displayMonth,
    this.sequenceNumber,
    this.imageUrl,
    this.imageActiveUrl,
    this.iconUrl,
    this.iconActiveUrl,
    this.iconCode,
    this.iconActiveCode,
    this.eventDay,
    this.startDatetime,
    this.endDatetime,
    this.maxAssignedCount,
    this.maxIssueBadgeCount,
    this.maxBadgeHoldersInsideVenue,
    this.isActiveForAssign,
    this.isActiveForIssueBadge,
    this.shortcode,
    this.weekDayName,
  });

  EventDays.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventId = json['event_id'];
    displayDay = json['display_day'];
    displayMonth = json['display_month'];
    sequenceNumber = json['sequence_number'];
    imageUrl = json['image_url'];
    imageActiveUrl = json['image_active_url'];
    iconUrl = json['icon_url'];
    iconActiveUrl = json['icon_active_url'];
    iconCode = json['icon_code'];
    iconActiveCode = json['icon_active_code'];
    eventDay = json['event_day'];
    startDatetime = json['start_datetime'];
    endDatetime = json['end_datetime'];
    maxAssignedCount = json['max_assigned_count'];
    maxIssueBadgeCount = json['max_issue_badge_count'];
    maxBadgeHoldersInsideVenue = json['max_badge_holders_inside_venue'];
    isActiveForAssign = json['is_active_for_assign'];
    isActiveForIssueBadge = json['is_active_for_issue_badge'];
    shortcode = json['shortcode'];
    weekDayName = json['week_day_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['event_id'] = eventId;
    data['display_day'] = displayDay;
    data['display_month'] = displayMonth;
    data['sequence_number'] = sequenceNumber;
    data['image_url'] = imageUrl;
    data['image_active_url'] = imageActiveUrl;
    data['icon_url'] = iconUrl;
    data['icon_active_url'] = iconActiveUrl;
    data['icon_code'] = iconCode;
    data['icon_active_code'] = iconActiveCode;
    data['event_day'] = eventDay;
    data['start_datetime'] = startDatetime;
    data['end_datetime'] = endDatetime;
    data['max_assigned_count'] = maxAssignedCount;
    data['max_issue_badge_count'] = maxIssueBadgeCount;
    data['max_badge_holders_inside_venue'] = maxBadgeHoldersInsideVenue;
    data['is_active_for_assign'] = isActiveForAssign;
    data['is_active_for_issue_badge'] = isActiveForIssueBadge;
    data['shortcode'] = shortcode;
    data['week_day_name'] = weekDayName;
    return data;
  }
}

class EventRegistrationFields {
  String? id;
  int? eventId;
  List<int>? eventRegisterTypeIds;
  String? displayName;
  String? inputType;
  dynamic options;
  String? registerPeopleColumnName;
  bool? isRegisterInput;
  bool? isRegisterRequired;
  bool? isRegisterTicketDisplay;

  EventRegistrationFields({
    this.id,
    this.eventId,
    this.eventRegisterTypeIds,
    this.displayName,
    this.inputType,
    this.options,
    this.registerPeopleColumnName,
    this.isRegisterInput,
    this.isRegisterRequired,
    this.isRegisterTicketDisplay,
  });

  EventRegistrationFields.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventId = json['event_id'];
    eventRegisterTypeIds = json['event_register_type_ids'].cast<int>();
    displayName = json['display_name'];
    inputType = json['input_type'];
    options = json['options'];
    registerPeopleColumnName = json['register_people_column_name'];
    isRegisterInput = json['is_register_input'];
    isRegisterRequired = json['is_register_required'];
    isRegisterTicketDisplay = json['is_register_ticket_display'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['event_id'] = eventId;
    data['event_register_type_ids'] = eventRegisterTypeIds;
    data['display_name'] = displayName;
    data['input_type'] = inputType;
    data['options'] = options;
    data['register_people_column_name'] = registerPeopleColumnName;
    data['is_register_input'] = isRegisterInput;
    data['is_register_required'] = isRegisterRequired;
    data['is_register_ticket_display'] = isRegisterTicketDisplay;
    return data;
  }
}

class HostInfo {
  int? id;
  int? eventId;
  String? hostType;
  String? companyName;
  int? companyUserid;
  String? mediaType;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  String? website;
  int? sequence;

  HostInfo({
    this.id,
    this.eventId,
    this.hostType,
    this.companyName,
    this.companyUserid,
    this.mediaType,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.website,
    this.sequence,
  });

  HostInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventId = json['event_id'];
    hostType = json['host_type'];
    companyName = json['company_name'];
    companyUserid = json['company_userid'];
    mediaType = json['media_type'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    website = json['website'];
    sequence = json['sequence'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['event_id'] = eventId;
    data['host_type'] = hostType;
    data['company_name'] = companyName;
    data['company_userid'] = companyUserid;
    data['media_type'] = mediaType;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['website'] = website;
    data['sequence'] = sequence;
    return data;
  }
}

class CohostInfo {
  int? id;
  int? eventId;
  String? hostType;
  String? companyName;
  int? companyUserid;
  String? mediaType;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  String? website;
  int? sequence;

  CohostInfo({
    this.id,
    this.eventId,
    this.hostType,
    this.companyName,
    this.companyUserid,
    this.mediaType,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.website,
    this.sequence,
  });

  CohostInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventId = json['event_id'];
    hostType = json['host_type'];
    companyName = json['company_name'];
    companyUserid = json['company_userid'];
    mediaType = json['media_type'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    website = json['website'];
    sequence = json['sequence'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['event_id'] = eventId;
    data['host_type'] = hostType;
    data['company_name'] = companyName;
    data['company_userid'] = companyUserid;
    data['media_type'] = mediaType;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['website'] = website;
    data['sequence'] = sequence;
    return data;
  }
}

class SponserInfo {
  int? id;
  int? eventId;
  String? hostType;
  String? companyName;
  int? companyUserid;
  String? mediaType;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  String? website;
  int? sequence;

  SponserInfo({
    this.id,
    this.eventId,
    this.hostType,
    this.companyName,
    this.companyUserid,
    this.mediaType,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.website,
    this.sequence,
  });

  SponserInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventId = json['event_id'];
    hostType = json['host_type'];
    companyName = json['company_name'];
    companyUserid = json['company_userid'];
    mediaType = json['media_type'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    website = json['website'];
    sequence = json['sequence'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['event_id'] = eventId;
    data['host_type'] = hostType;
    data['company_name'] = companyName;
    data['company_userid'] = companyUserid;
    data['media_type'] = mediaType;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['website'] = website;
    data['sequence'] = sequence;
    return data;
  }
}

class SupportedbyInfo {
  int? id;
  int? eventId;
  String? hostType;
  String? companyName;
  int? companyUserid;
  String? mediaType;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  String? website;
  int? sequence;

  SupportedbyInfo({
    this.id,
    this.eventId,
    this.hostType,
    this.companyName,
    this.companyUserid,
    this.mediaType,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.website,
    this.sequence,
  });

  SupportedbyInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventId = json['event_id'];
    hostType = json['host_type'];
    companyName = json['company_name'];
    companyUserid = json['company_userid'];
    mediaType = json['media_type'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    website = json['website'];
    sequence = json['sequence'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['event_id'] = eventId;
    data['host_type'] = hostType;
    data['company_name'] = companyName;
    data['company_userid'] = companyUserid;
    data['media_type'] = mediaType;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['website'] = website;
    data['sequence'] = sequence;
    return data;
  }
}

class EventMyTickets {
  int? ticketsBoughtByMe;
  int? assignedTicketsBoughtByMe;
  int? unassignedTicketsBoughtByMe;
  int? ticketsAssignedForMe;
  int? eventPendingInvitationCount;

  EventMyTickets({
    this.ticketsBoughtByMe,
    this.assignedTicketsBoughtByMe,
    this.unassignedTicketsBoughtByMe,
    this.ticketsAssignedForMe,
    this.eventPendingInvitationCount,
  });

  EventMyTickets.fromJson(Map<String, dynamic> json) {
    ticketsBoughtByMe = json['tickets_bought_by_me'];
    assignedTicketsBoughtByMe = json['assigned_tickets_bought_by_me'];
    unassignedTicketsBoughtByMe = json['unassigned_tickets_bought_by_me'];
    ticketsAssignedForMe = json['tickets_assigned_for_me'];
    eventPendingInvitationCount = json['event_pending_invitation_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['tickets_bought_by_me'] = ticketsBoughtByMe;
    data['assigned_tickets_bought_by_me'] = assignedTicketsBoughtByMe;
    data['unassigned_tickets_bought_by_me'] = unassignedTicketsBoughtByMe;
    data['tickets_assigned_for_me'] = ticketsAssignedForMe;
    data['event_pending_invitation_count'] = eventPendingInvitationCount;
    return data;
  }
}
