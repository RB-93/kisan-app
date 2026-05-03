import '../helper/constants.dart';

class PendingInvitesResponse {
  PendingInvitesResponse({
    required this.responseCode,
    required this.message,
    required this.success,
    required this.pendingInviteData,
    required this.count,
    required this.timeInMillis,
  });
  late final int responseCode;
  late final String message;
  late final String success;
  late final List<MultiEventInviteData> pendingInviteData;
  late final int count;
  late final int timeInMillis;

  PendingInvitesResponse.fromJson(Map<String, dynamic> json) {
    responseCode = json['response_code'];
    message = json['message'];
    success = json['success'];
    pendingInviteData = List.from(json['data'])
        .map((e) => MultiEventInviteData.fromJson(e))
        .toList();
    count = json['count'];
    timeInMillis = json['timeInMillis'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['response_code'] = responseCode;
    data['message'] = message;
    data['success'] = success;
    data['data'] = pendingInviteData.map((e) => e.toJson()).toList();
    data['count'] = count;
    data['timeInMillis'] = timeInMillis;
    return data;
  }
}

class MultiEventInviteData {
  MultiEventInviteData({
    required this.invites,
    required this.eventDetails,
  });
  late final List<Invites> invites;
  late final MyPendingInvitesEventDetails eventDetails;

  MultiEventInviteData.fromJson(Map<String, dynamic> json) {
    invites =
        List.from(json['invites']).map((e) => Invites.fromJson(e)).toList();
    eventDetails = MyPendingInvitesEventDetails.fromJson(json['event_details']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['invites'] = invites.map((e) => e.toJson()).toList();
    data['event_details'] = eventDetails.toJson();
    return data;
  }
}

class Invites {
  Invites({
    required this.id,
    required this.eventId,
    required this.invitationCode,
    required this.eventExhibitorStallId,
    required this.invitedByUserid,
    required this.invitedForUserid,
    required this.invitedDatetime,
    required this.invitedSource,
    required this.invitedClientId,
    required this.eventRegisterTypeId,
    required this.invitedLang,
    required this.userId,
    required this.countryCode,
    required this.mobile,
    required this.firstName,
    required this.lastName,
    required this.state,
    required this.city,
    required this.ticketId,
    required this.csvId,
    required this.acceptedClientId,
    required this.lastResentDatetime,
    required this.resentCount,
    required this.lastResentUserId,
    required this.isActive,
    required this.deactivatedDatetime,
    required this.deactivatedByUserid,
    required this.imageUrl,
    required this.email,
    required this.smsSendDatetime,
    required this.isPhoneContact,
    required this.isHistory,
    required this.emailCronCount,
    required this.emailSentDatetime,
    required this.smsCronCount,
    required this.appDisplayName,
    required this.mediaUrl,
    required this.bigthumbUrl,
    required this.smallthumbUrl,
    required this.ticketTypeCode,
    required this.ticketTypeName,
    required this.badgeType,
    required this.entryType,
    required this.forr,
    required this.isInvite,
    required this.isOnline,
    required this.isPreRegister,
    required this.ticketPrimaryColor,
    required this.ticketSecondaryColor,
    required this.registerInstructions,
    required this.ticketNote,
    required this.ticketIconUrl,
    required this.unassignedUserLogo,
    required this.selectContactLogo,
    required this.invitedByOrganisationName,
    required this.invitedByBrandname,
    required this.invitedByImageUrl,
    required this.invitedByImageBigthumbUrl,
    required this.invitedByImageSmallthumbUrl,
    required this.eventRegisterSummaryId,
  });
  late final String id;
  late final int eventId;
  late final int invitationCode;
  late final int eventExhibitorStallId;
  late final int invitedByUserid;
  late final int invitedForUserid;
  late final String invitedDatetime;
  late final String invitedSource;
  late final String invitedClientId;
  late final int eventRegisterTypeId;
  late final String invitedLang;
  late final int userId;
  late final String countryCode;
  late final String mobile;
  late final String firstName;
  late final String lastName;
  String? state;
  String? city;
  late final int? ticketId;
  late final int? csvId;
  late final int? acceptedClientId;
  late final String? lastResentDatetime;
  late final int? resentCount;
  late final String? lastResentUserId;
  late final bool isActive;
  late final String? deactivatedDatetime;
  late final String? deactivatedByUserid;
  late final String? imageUrl;
  late final String? email;
  late final String? smsSendDatetime;
  late final bool isPhoneContact;
  late final bool isHistory;
  late final int emailCronCount;
  late final String? emailSentDatetime;
  late final int smsCronCount;
  late final String? appDisplayName;
  late final String? mediaUrl;
  late final String? bigthumbUrl;
  late final String? smallthumbUrl;
  late final String ticketTypeCode;
  late final String ticketTypeName;
  late final String? badgeType;
  late final String entryType;
  late final String forr;
  late final bool isInvite;
  late final bool isOnline;
  late final bool isPreRegister;
  late final String? ticketPrimaryColor;
  late final String? ticketSecondaryColor;
  late final String? registerInstructions;
  late final String? ticketNote;
  late final String? ticketIconUrl;
  late final String? unassignedUserLogo;
  late final String? selectContactLogo;
  late final String invitedByOrganisationName;
  late final String invitedByBrandname;
  late final String? invitedByImageUrl;
  late final String? invitedByImageBigthumbUrl;
  late final String? invitedByImageSmallthumbUrl;
  late final String? eventRegisterSummaryId;

  String get inviteState {
    if (state == null || state == '') {
      state = kProfile.state;
    }

    return state!;
  }

  String get inviteCity {
    if (city == null || city == '') {
      city = kProfile.city;
    }

    return city!;
  }

  Invites.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventId = json['event_id'];
    invitationCode = json['invitation_code'];
    eventExhibitorStallId = json['event_exhibitor_stall_id'];
    invitedByUserid = json['invited_by_userid'];
    invitedForUserid = json['invited_for_userid'];
    invitedDatetime = json['invited_datetime'];
    invitedSource = json['invited_source'];
    invitedClientId = json['invited_client_id'];
    eventRegisterTypeId = json['event_register_type_id'];
    invitedLang = json['invited_lang'];
    userId = json['user_id'];
    countryCode = json['country_code'];
    mobile = json['mobile'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    state = json['state'];
    city = json['city'];
    ticketId = json['ticket_id'];
    csvId = json['csv_id'];
    acceptedClientId = json['accepted_client_id'];
    lastResentDatetime = json['last_resent_datetime'];
    resentCount = json['resent_count'];
    lastResentUserId = json['last_resent_user_id'];
    isActive = json['is_active'];
    deactivatedDatetime = json['deactivated_datetime'];
    deactivatedByUserid = json['deactivated_by_userid'];
    imageUrl = json['image_url'];
    email = json['email'];
    smsSendDatetime = json['sms_send_datetime'];
    isPhoneContact = json['is_phone_contact'];
    isHistory = json['is_history'];
    emailCronCount = json['email_cron_count'];
    emailSentDatetime = json['email_sent_datetime'];
    smsCronCount = json['sms_cron_count'];
    appDisplayName = json['app_display_name'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    ticketTypeCode = json['ticket_type_code'];
    ticketTypeName = json['ticket_type_name'];
    badgeType = json['badge_type'];
    entryType = json['entry_type'];
    forr = json['for'];
    isInvite = json['is_invite'];
    isOnline = json['is_online'];
    isPreRegister = json['is_pre_register'];
    ticketPrimaryColor = json['ticket_primary_color'];
    ticketSecondaryColor = json['ticket_secondary_color'];
    registerInstructions = json['register_instructions'];
    ticketNote = json['ticket_note'];
    ticketIconUrl = json['ticket_icon_url'];
    unassignedUserLogo = json['unassigned_user_logo'];
    selectContactLogo = json['select_contact_logo'];
    invitedByOrganisationName = json['invited_by_organisation_name'];
    invitedByBrandname = json['invited_by_brandname'];
    invitedByImageUrl = json['invited_by_image_url'];
    invitedByImageBigthumbUrl = json['invited_by_image_bigthumb_url'];
    invitedByImageSmallthumbUrl = json['invited_by_image_smallthumb_url'];
    eventRegisterSummaryId = json['event_register_summary_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['event_id'] = eventId;
    data['invitation_code'] = invitationCode;
    data['event_exhibitor_stall_id'] = eventExhibitorStallId;
    data['invited_by_userid'] = invitedByUserid;
    data['invited_for_userid'] = invitedForUserid;
    data['invited_datetime'] = invitedDatetime;
    data['invited_source'] = invitedSource;
    data['invited_client_id'] = invitedClientId;
    data['event_register_type_id'] = eventRegisterTypeId;
    data['invited_lang'] = invitedLang;
    data['user_id'] = userId;
    data['country_code'] = countryCode;
    data['mobile'] = mobile;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['state'] = state;
    data['city'] = city;
    data['ticket_id'] = ticketId;
    data['csv_id'] = csvId;
    data['accepted_client_id'] = acceptedClientId;
    data['last_resent_datetime'] = lastResentDatetime;
    data['resent_count'] = resentCount;
    data['last_resent_user_id'] = lastResentUserId;
    data['is_active'] = isActive;
    data['deactivated_datetime'] = deactivatedDatetime;
    data['deactivated_by_userid'] = deactivatedByUserid;
    data['image_url'] = imageUrl;
    data['email'] = email;
    data['sms_send_datetime'] = smsSendDatetime;
    data['is_phone_contact'] = isPhoneContact;
    data['is_history'] = isHistory;
    data['email_cron_count'] = emailCronCount;
    data['email_sent_datetime'] = emailSentDatetime;
    data['sms_cron_count'] = smsCronCount;
    data['app_display_name'] = appDisplayName;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['ticket_type_code'] = ticketTypeCode;
    data['ticket_type_name'] = ticketTypeName;
    data['badge_type'] = badgeType;
    data['entry_type'] = entryType;
    data['for'] = forr;
    data['is_invite'] = isInvite;
    data['is_online'] = isOnline;
    data['is_pre_register'] = isPreRegister;
    data['ticket_primary_color'] = ticketPrimaryColor;
    data['ticket_secondary_color'] = ticketSecondaryColor;
    data['register_instructions'] = registerInstructions;
    data['ticket_note'] = ticketNote;
    data['ticket_icon_url'] = ticketIconUrl;
    data['unassigned_user_logo'] = unassignedUserLogo;
    data['select_contact_logo'] = selectContactLogo;
    data['invited_by_organisation_name'] = invitedByOrganisationName;
    data['invited_by_brandname'] = invitedByBrandname;
    data['invited_by_image_url'] = invitedByImageUrl;
    data['invited_by_image_bigthumb_url'] = invitedByImageBigthumbUrl;
    data['invited_by_image_smallthumb_url'] = invitedByImageSmallthumbUrl;
    data['event_register_summary_id'] = eventRegisterSummaryId;
    return data;
  }
}

class MyPendingInvitesEventDetails {
  MyPendingInvitesEventDetails({
    required this.allowMeetingRequest,
    required this.allowMitraRegister,
    required this.allowPreRegister,
    this.arrivedVisitorCountColumn,
    this.arrivedVisitorsMapDataJsonLink,
    required this.assignTicketAfterPayment,
    this.assignTicketDeeplinkPrefix,
    required this.createUserForOnsiteVisitor,
    required this.displayEndDate,
    required this.displayStartDate,
    required this.emailDate,
    required this.emailName,
    required this.emailVenue,
    required this.eventDaysActive,
    required this.eventHostCity,
    required this.eventHostState,
    required this.eventId,
    required this.eventInvoiceState,
    required this.eventOrgInvoiceAddress,
    required this.eventOrgInvoiceName,
    required this.eventPrimaryColor,
    required this.eventSecondaryColor,
    required this.eventcode,
    this.exhInviteDeeplink,
    required this.gstin,
    this.invitationPrefix,
    required this.inviteMembershipEndDatetime,
    required this.isFreePreRegister,
    required this.isPaidPreRegister,
    this.maxCouponCodeLimit,
    required this.maxMeetingRequestCount,
    this.meetingRequestField5,
    this.minPaidTktCntMitra,
    this.mitraDashboardLink,
    this.mitraTags,
    required this.pan,
    this.razorpayKey,
    this.razorpaySecretKey,
    this.regVisitorCountColumn,
    this.registerVisitorOccupations,
    this.registeredVisitorsMapDataJsonLink,
    required this.registrationEndDate,
    required this.registrationStartDate,
    required this.sac,
    required this.smsDate,
    required this.smsTitle,
    required this.smsVenue,
    this.useMitraCouponLongLinkPrefix,
    this.useMitraCouponShortLinkPrefix,
    required this.visitorAppLink,
    required this.whatsappNotificationImageUrl,
    this.appLandingLogo,
    required this.appDetailsLogo,
    required this.appTicketLogo,
    required this.visitorRegisterTcLink,
    required this.sendVisitorPreRegisterEmail,
    required this.sendVisitorPreRegisterSms,
    required this.sendVisitorPreRegisterWhatsapp,
    required this.visitorSupportContactEmail,
    required this.visitorSupportContactPhone,
    this.visitorPreRegisterAdminEmails,
    required this.about,
    this.aboutBengali,
    this.aboutGujarati,
    required this.aboutHindi,
    this.aboutKannada,
    this.aboutMalayalam,
    required this.aboutMarathi,
    this.aboutOriya,
    this.aboutPunjabi,
    this.aboutTamil,
    this.aboutTelugu,
    required this.address,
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
    required this.allowToAddHistoryAfterTicketAssign,
    required this.catalogueEndDate,
    required this.catalogueStartDate,
    this.categoryIds,
    required this.createdDate,
    this.duration,
    required this.emailFooterImagePath,
    required this.emailHeaderImagePath,
    required this.emailRegards,
    required this.endDate,
    required this.eventBrochureLink,
    required this.eventCalenderImage,
    required this.eventDashboardLogoColor,
    required this.eventDashboardLogoWhite,
    required this.eventNameHindi,
    required this.eventNameMarathi,
    required this.eventNotes,
    this.eventRegistrationType,
    this.eventShortName,
    required this.exhBannerImage,
    required this.featured,
    this.featuredEndDate,
    this.featuredNote,
    this.featuredStartDate,
    required this.hasStalls,
    required this.imageMaxColor,
    required this.imagePath,
    required this.imagePathMedium,
    required this.imagePathSmall,
    this.invoicePrefix,
    required this.isDigital,
    required this.isOffline,
    this.isPaid,
    this.language,
    required this.latitude,
    required this.layoutLink,
    required this.longitude,
    required this.mapImageUrl,
    this.masterEventId,
    required this.mediaType,
    required this.mediaUrl,
    this.meetingId,
    this.meetingLink,
    this.meetingPassword,
    this.membershipRequired,
    required this.nature,
    this.originalMediaUrl,
    this.pavilionId,
    this.receiptPrefix,
    this.rescheduledImageUrl,
    required this.scheduledDate,
    this.scheduledEndDate,
    required this.scheduledTime,
    required this.shareLink,
    required this.startDate,
    required this.staticBaseUrl,
    required this.status,
    this.subcategoryIds,
    this.ticketShortlinkPrefix,
    required this.title,
    required this.type,
    required this.userId,
    required this.videoUrl,
    required this.webinarIds,
    required this.website,
    required this.emailRequiredVisitorSignUp,
    required this.allowOrgSendGuestInvitation,
    required this.allowOrgSendTeamInvitation,
    required this.allowConnectSendGuestInvitation,
    required this.allowConnectSendTeamInvitation,
    required this.allowConnectBuyExtraItems,
    required this.allowConnectScanVisitorBadges,
    required this.eventStatus,
    required this.allowExhibitorRegister,
    required this.showExhibitor,
    required this.allowConnectFarmerRegister,
    required this.allowToRegister,
    required this.allowEditFasciaName,
    required this.allowIssueGatePass,
  });
  late final bool allowMeetingRequest;
  late final bool allowMitraRegister;
  late final bool allowPreRegister;
  late final dynamic arrivedVisitorCountColumn;
  late final dynamic arrivedVisitorsMapDataJsonLink;
  late final int assignTicketAfterPayment;
  late final dynamic assignTicketDeeplinkPrefix;
  late final bool createUserForOnsiteVisitor;
  late final String displayEndDate;
  late final String displayStartDate;
  late final String emailDate;
  late final String emailName;
  late final String emailVenue;
  late final bool eventDaysActive;
  late final String eventHostCity;
  late final String eventHostState;
  late final int eventId;
  late final String eventInvoiceState;
  late final String eventOrgInvoiceAddress;
  late final String eventOrgInvoiceName;
  late final String eventPrimaryColor;
  late final String eventSecondaryColor;
  late final String eventcode;
  late final dynamic exhInviteDeeplink;
  late final String gstin;
  late final dynamic invitationPrefix;
  late final String inviteMembershipEndDatetime;
  late final bool isFreePreRegister;
  late final bool isPaidPreRegister;
  late final dynamic maxCouponCodeLimit;
  late final int maxMeetingRequestCount;
  late final dynamic meetingRequestField5;
  late final dynamic minPaidTktCntMitra;
  late final dynamic mitraDashboardLink;
  late final dynamic mitraTags;
  late final String pan;
  late final dynamic razorpayKey;
  late final dynamic razorpaySecretKey;
  late final dynamic regVisitorCountColumn;
  late final dynamic registerVisitorOccupations;
  late final dynamic registeredVisitorsMapDataJsonLink;
  late final String registrationEndDate;
  late final String registrationStartDate;
  late final String sac;
  late final String smsDate;
  late final String smsTitle;
  late final String smsVenue;
  late final dynamic useMitraCouponLongLinkPrefix;
  late final dynamic useMitraCouponShortLinkPrefix;
  late final String visitorAppLink;
  late final String whatsappNotificationImageUrl;
  late final dynamic appLandingLogo;
  late final String? appDetailsLogo;
  late final String appTicketLogo;
  late final String? visitorRegisterTcLink;
  late final bool sendVisitorPreRegisterEmail;
  late final bool sendVisitorPreRegisterSms;
  late final bool sendVisitorPreRegisterWhatsapp;
  late final String? visitorSupportContactEmail;
  late final String? visitorSupportContactPhone;
  late final dynamic visitorPreRegisterAdminEmails;
  late final String about;
  late final dynamic aboutBengali;
  late final dynamic aboutGujarati;
  late final String aboutHindi;
  late final dynamic aboutKannada;
  late final dynamic aboutMalayalam;
  late final String aboutMarathi;
  late final dynamic aboutOriya;
  late final dynamic aboutPunjabi;
  late final dynamic aboutTamil;
  late final dynamic aboutTelugu;
  late final String address;
  late final dynamic addressBengali;
  late final dynamic addressGujarati;
  late final dynamic addressHindi;
  late final dynamic addressKannada;
  late final dynamic addressMalayalam;
  late final dynamic addressMarathi;
  late final dynamic addressOriya;
  late final dynamic addressPunjabi;
  late final dynamic addressTamil;
  late final dynamic addressTelugu;
  late final bool allowToAddHistoryAfterTicketAssign;
  late final String catalogueEndDate;
  late final String catalogueStartDate;
  late final dynamic categoryIds;
  late final String createdDate;
  late final dynamic duration;
  late final String emailFooterImagePath;
  late final String emailHeaderImagePath;
  late final String emailRegards;
  late final String endDate;
  late final String? eventBrochureLink;
  late final String eventCalenderImage;
  late final String eventDashboardLogoColor;
  late final String eventDashboardLogoWhite;
  late final String eventNameHindi;
  late final String eventNameMarathi;
  late final String eventNotes;
  late final dynamic eventRegistrationType;
  late final dynamic eventShortName;
  late final String exhBannerImage;
  late final int featured;
  late final dynamic featuredEndDate;
  late final dynamic featuredNote;
  late final dynamic featuredStartDate;
  late final bool hasStalls;
  late final String imageMaxColor;
  late final String imagePath;
  late final String imagePathMedium;
  late final String imagePathSmall;
  late final dynamic invoicePrefix;
  late final bool isDigital;
  late final bool isOffline;
  late final dynamic isPaid;
  late final dynamic language;
  late final String latitude;
  late final String layoutLink;
  late final String longitude;
  late final String mapImageUrl;
  late final dynamic masterEventId;
  late final String mediaType;
  late final String mediaUrl;
  late final dynamic meetingId;
  late final dynamic meetingLink;
  late final dynamic meetingPassword;
  late final dynamic membershipRequired;
  late final bool nature;
  late final dynamic originalMediaUrl;
  late final dynamic pavilionId;
  late final dynamic receiptPrefix;
  late final dynamic rescheduledImageUrl;
  late final String scheduledDate;
  late final dynamic scheduledEndDate;
  late final String scheduledTime;
  late final String shareLink;
  late final String startDate;
  late final String staticBaseUrl;
  late final String status;
  late final dynamic subcategoryIds;
  late final dynamic ticketShortlinkPrefix;
  late final String title;
  late final String type;
  late final int userId;
  late final String videoUrl;
  late final String webinarIds;
  late final String? website;
  late final bool emailRequiredVisitorSignUp;
  late final bool allowOrgSendGuestInvitation;
  late final bool allowOrgSendTeamInvitation;
  late final bool allowConnectSendGuestInvitation;
  late final bool allowConnectSendTeamInvitation;
  late final bool allowConnectBuyExtraItems;
  late final bool allowConnectScanVisitorBadges;
  late final String eventStatus;
  late final bool allowExhibitorRegister;
  late final bool showExhibitor;
  late final bool allowConnectFarmerRegister;
  late final int allowToRegister;
  late final bool allowEditFasciaName;
  late final int allowIssueGatePass;

  MyPendingInvitesEventDetails.fromJson(Map<String, dynamic> json) {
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
    final data = <String, dynamic>{};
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
