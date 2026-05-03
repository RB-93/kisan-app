import '../../../logger.dart';

class MyTicketsResponse {
  int? responseCode;
  String? message;
  String? success;
  List<MultiEventData>? data;
  int? count;
  int? timeInMillis;

  MyTicketsResponse({
    this.responseCode,
    this.message,
    this.success,
    this.data,
    this.count,
    this.timeInMillis,
  });

  MyTicketsResponse.fromJson(Map<String, dynamic> json) {
    try {
      responseCode = json['response_code'];
      message = json['message'];
      success = json['success'];
      if (json['data'] != null) {
        data = <MultiEventData>[];

        for (var v in json['data']) {
          data!.add(MultiEventData.fromJson(v));
        }
      }
      count = json['count'];
      timeInMillis = json['timeInMillis'];
    } catch (e) {
      logger.e('Error in getting My Tickets JSON response\n$e');
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['response_code'] = responseCode;
    data['message'] = message;
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['count'] = count;
    data['timeInMillis'] = timeInMillis;
    return data;
  }
}

class MultiEventData {
  List<Tickets>? tickets;
  MyTicketsEventDetails? eventDetails;

  MultiEventData({
    this.tickets,
    this.eventDetails,
  });

  MultiEventData.fromJson(Map<String, dynamic> json) {
    if (json['tickets'] != null) {
      tickets = <Tickets>[];
      json['tickets'].forEach((v) {
        try {
          // print(v);
          var tik = Tickets.fromJson(v);
          tik.eventLogo = json['event_details']['app_ticket_logo'];
          tickets!.add(tik);
        } catch (e) {
          // print(e);
        }
      });
    }
    eventDetails = json['event_details'] != null
        ? MyTicketsEventDetails.fromJson(json['event_details'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (tickets != null) {
      data['tickets'] = tickets!.map((v) => v.toJson()).toList();
    }
    if (eventDetails != null) {
      data['event_details'] = eventDetails!.toJson();
    }
    return data;
  }
}

class Tickets {
  Tickets({
    required this.id,
    required this.eventId,
    required this.registerPeopleId,
    required this.buyerId,
    required this.ticketCode,
    required this.createdDatetime,
    required this.badgeCode,
    required this.badgeCreatedDatetime,
    required this.eventRegisterSummaryId,
    required this.eventRegisterTypeId,
    required this.userId,
    required this.mobile,
    required this.firstName,
    required this.lastName,
    required this.imageUrl,
    required this.assignedDatetime,
    required this.state,
    required this.city,
    required this.assignSource,
    required this.paidAmount,
    required this.assignLanguage,
    required this.status,
    required this.source,
    required this.language,
    required this.couponSection,
    required this.couponUuid,
    required this.couponId,
    required this.appDisplayName,
    required this.couponName,
    required this.mediaUrl,
    required this.bigthumbUrl,
    required this.smallthumbUrl,
    required this.ticketTypeCode,
    required this.ticketTypeName,
    required this.badgeType,
    required this.entryType,
    required this.ticketsFor,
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
    required this.badgeCreatedEventDayId,
    required this.assignedEventDayMasterId,
    required this.displayDay,
    required this.displayMonth,
    required this.weekDayName,
    required this.eventDay,
    required this.shortcode,
    required this.buyerMobile,
    required this.buyerFirstName,
    required this.buyerLastName,
    required this.buyerImageUrl,
    required this.buyerImageBigthumbUrl,
    required this.buyerImageSmallthumbUrl,
    required this.buyerOrganisationName,
    required this.buyerEmail,
    required this.invitedByOrganisationName,
    required this.invitedByBrandname,
    required this.invitedByImageUrl,
    required this.invitedByImageBigthumbUrl,
    required this.invitedByImageSmallthumbUrl,
    required this.invitedByOrgUserid,
    required this.invitationId,
    required this.email,
    required this.companyName,
    required this.designation,
    required this.eventLogo,
    required this.answerQuestion2,
    required this.appTicketLogo,
  });

  final int? id;
  final int? eventId;
  final String? registerPeopleId;
  final int? buyerId;
  final int? ticketCode;
  final String? createdDatetime;
  final String? badgeCode;
  final String? badgeCreatedDatetime;
  final String? eventRegisterSummaryId;
  final int? eventRegisterTypeId;
  final int? userId;
  final String? mobile;
  final String? firstName;
  final String? lastName;
  final String? imageUrl;
  final String? assignedDatetime;
  final String? state;
  final String? city;
  final String? assignSource;
  late final double? paidAmount;
  final dynamic assignLanguage;
  final String? status;
  final String? source;
  final String? language;
  final String? couponSection;
  final String? couponUuid;
  final int? couponId;
  final String? appDisplayName;
  final String? couponName;
  final String? mediaUrl;
  final String? bigthumbUrl;
  final String? smallthumbUrl;
  final String? ticketTypeCode;
  final String? ticketTypeName;
  final String? badgeType;
  final String? entryType;
  final String? ticketsFor;
  final bool? isInvite;
  final bool? isOnline;
  final bool? isPreRegister;
  final String? ticketPrimaryColor;
  final String? ticketSecondaryColor;
  final String? registerInstructions;
  final String? ticketNote;
  final String? ticketIconUrl;
  final String? unassignedUserLogo;
  final String? selectContactLogo;
  final int? badgeCreatedEventDayId;
  final int? assignedEventDayMasterId;
  final String? displayDay;
  final String? displayMonth;
  final String? weekDayName;
  final String? eventDay;
  final String? shortcode;
  final String? buyerMobile;
  final String? buyerFirstName;
  final String? buyerLastName;
  final String? buyerImageUrl;
  final String? buyerImageBigthumbUrl;
  final String? buyerImageSmallthumbUrl;
  final String? buyerOrganisationName;
  final String? buyerEmail;
  final String? invitedByOrganisationName;
  final String? invitedByBrandname;
  final String? invitedByImageUrl;
  final String? invitedByImageBigthumbUrl;
  final String? invitedByImageSmallthumbUrl;
  final int? invitedByOrgUserid;
  final String? invitationId;
  final String? email;
  final String? companyName;
  final String? designation;
  final String? answerQuestion2;
  String? eventLogo;
  String? appTicketLogo;

  TicketType get ticketType {
    if (entryType != null) {
      if (entryType!.contains('multi')) {
        return TicketType.multi;
      }
    }

    return TicketType.single;
  }

  factory Tickets.fromJson(Map<String, dynamic> json) {
    return Tickets(
      id: json["id"],
      eventId: json["event_id"],
      registerPeopleId: json["register_people_id"],
      buyerId: json["buyer_id"],
      ticketCode: json["ticket_code"],
      createdDatetime: json["created_datetime"],
      badgeCode: json["badge_code"],
      badgeCreatedDatetime: json["badge_created_datetime"],
      eventRegisterSummaryId: json["event_register_summary_id"],
      eventRegisterTypeId: json["event_register_type_id"],
      userId: json["user_id"],
      mobile: json["mobile"],
      firstName: json["first_name"],
      lastName: json["last_name"],
      imageUrl: json["image_url"],
      assignedDatetime: json["assigned_datetime"],
      state: json["state"],
      city: json["city"],
      assignSource: json["assign_source"],
      paidAmount: json["paid_amount"],
      assignLanguage: json["assign_language"],
      status: json["status"],
      source: json["source"],
      language: json["language"],
      couponSection: json["coupon_section"],
      couponUuid: json["coupon_uuid"],
      couponId: json["coupon_id"],
      appDisplayName: json["app_display_name"],
      couponName: json["coupon_name"],
      mediaUrl: json["media_url"],
      bigthumbUrl: json["bigthumb_url"],
      smallthumbUrl: json["smallthumb_url"],
      ticketTypeCode: json["ticket_type_code"],
      ticketTypeName: json["ticket_type_name"],
      badgeType: json["badge_type"],
      entryType: json["entry_type"],
      ticketsFor: json["for"],
      isInvite: json["is_invite"],
      isOnline: json["is_online"],
      isPreRegister: json["is_pre_register"],
      ticketPrimaryColor: json["ticket_primary_color"],
      ticketSecondaryColor: json["ticket_secondary_color"],
      registerInstructions: json["register_instructions"],
      ticketNote: json["ticket_note"],
      ticketIconUrl: json["ticket_icon_url"],
      unassignedUserLogo: json["unassigned_user_logo"],
      selectContactLogo: json["select_contact_logo"],
      badgeCreatedEventDayId: json["badge_created_event_day_id"],
      assignedEventDayMasterId: json["assigned_event_day_master_id"],
      displayDay: json["display_day"],
      displayMonth: json["display_month"],
      weekDayName: json["week_day_name"],
      eventDay: json["event_day"],
      shortcode: json["shortcode"],
      buyerMobile: json["buyer_mobile"],
      buyerFirstName: json["buyer_first_name"],
      buyerLastName: json["buyer_last_name"],
      buyerImageUrl: json["buyer_image_url"],
      buyerImageBigthumbUrl: json["buyer_image_bigthumb_url"],
      buyerImageSmallthumbUrl: json["buyer_image_smallthumb_url"],
      buyerOrganisationName: json["buyer_organisation_name"],
      buyerEmail: json["buyer_email"],
      invitedByOrganisationName: json["invited_by_organisation_name"],
      invitedByBrandname: json["invited_by_brandname"],
      invitedByImageUrl: json["invited_by_image_url"],
      invitedByImageBigthumbUrl: json["invited_by_image_bigthumb_url"],
      invitedByImageSmallthumbUrl: json["invited_by_image_smallthumb_url"],
      invitedByOrgUserid: json["invited_by_org_userid"],
      invitationId: json["invitation_id"],
      email: json["email"],
      companyName: json["company_name"],
      designation: json["designation"],
      eventLogo: json["event_logo"],
      answerQuestion2: json["answer_question_2"],
      appTicketLogo: json["app_ticket_logo"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "event_id": eventId,
        "register_people_id": registerPeopleId,
        "buyer_id": buyerId,
        "ticket_code": ticketCode,
        "created_datetime": createdDatetime,
        "badge_code": badgeCode,
        "badge_created_datetime": badgeCreatedDatetime,
        "event_register_summary_id": eventRegisterSummaryId,
        "event_register_type_id": eventRegisterTypeId,
        "user_id": userId,
        "mobile": mobile,
        "first_name": firstName,
        "last_name": lastName,
        "image_url": imageUrl,
        "assigned_datetime": assignedDatetime,
        "state": state,
        "city": city,
        "assign_source": assignSource,
        "paid_amount": paidAmount,
        "assign_language": assignLanguage,
        "status": status,
        "source": source,
        "language": language,
        "coupon_section": couponSection,
        "coupon_uuid": couponUuid,
        "coupon_id": couponId,
        "app_display_name": appDisplayName,
        "coupon_name": couponName,
        "media_url": mediaUrl,
        "bigthumb_url": bigthumbUrl,
        "smallthumb_url": smallthumbUrl,
        "ticket_type_code": ticketTypeCode,
        "ticket_type_name": ticketTypeName,
        "badge_type": badgeType,
        "entry_type": entryType,
        "for": ticketsFor,
        "is_invite": isInvite,
        "is_online": isOnline,
        "is_pre_register": isPreRegister,
        "ticket_primary_color": ticketPrimaryColor,
        "ticket_secondary_color": ticketSecondaryColor,
        "register_instructions": registerInstructions,
        "ticket_note": ticketNote,
        "ticket_icon_url": ticketIconUrl,
        "unassigned_user_logo": unassignedUserLogo,
        "select_contact_logo": selectContactLogo,
        "badge_created_event_day_id": badgeCreatedEventDayId,
        "assigned_event_day_master_id": assignedEventDayMasterId,
        "display_day": displayDay,
        "display_month": displayMonth,
        "week_day_name": weekDayName,
        "event_day": eventDay,
        "shortcode": shortcode,
        "buyer_mobile": buyerMobile,
        "buyer_first_name": buyerFirstName,
        "buyer_last_name": buyerLastName,
        "buyer_image_url": buyerImageUrl,
        "buyer_image_bigthumb_url": buyerImageBigthumbUrl,
        "buyer_image_smallthumb_url": buyerImageSmallthumbUrl,
        "buyer_organisation_name": buyerOrganisationName,
        "buyer_email": buyerEmail,
        "invited_by_organisation_name": invitedByOrganisationName,
        "invited_by_brandname": invitedByBrandname,
        "invited_by_image_url": invitedByImageUrl,
        "invited_by_image_bigthumb_url": invitedByImageBigthumbUrl,
        "invited_by_image_smallthumb_url": invitedByImageSmallthumbUrl,
        "invited_by_org_userid": invitedByOrgUserid,
        "invitation_id": invitationId,
        "email": email,
        "company_name": companyName,
        "designation": designation,
        "event_logo": eventLogo,
        "answer_question_2": answerQuestion2,
        "app_ticket_logo": appTicketLogo,
      };
}

class MyTicketsEventDetails {
  String? eventcode;
  int? eventId;
  String? displayStartDate;
  String? displayEndDate;
  String? registrationStartDate;
  String? registrationEndDate;
  String? orgInviteStartDate;
  String? orgInviteEndDate;
  int? assignTicketAfterPayment;
  int? greenpassMemberFirstOrderDiscount;
  String? orgSendGuestTicketInvitationStartDatetime;
  String? orgSendGuestTicketInvitationEndDatetime;
  String? orgSendTeamTicketInvitationStartDatetime;
  String? orgSendTeamTicketInvitationEndDatetime;
  String? connectSendGuestTicketInvitationStartDatetime;
  String? connectSendGuestTicketInvitationEndDatetime;
  String? connectSendTeamTicketInvitationStartDatetime;
  String? connectSendTeamTicketInvitationEndDatetime;
  bool? orgSendGuestTicketInvitation;
  bool? connectSendGuestTicketInvitation;
  bool? orgSendTeamTicketInvitation;
  bool? connectSendTeamTicketInvitation;
  bool? connectBuyExtraItems;
  String? connectBuyExtraItemsStartDatetime;
  String? connectBuyExtraItemsEndDatetime;
  bool? connectScanVisitorBadges;
  String? connectScanVisitorBadgesStartDatetime;
  String? connectScanVisitorBadgesEndDatetime;
  String? inviteMembershipEndDatetime;
  int? maxRecordsEventCodeScansSync;
  int? maxBadgesInsideVenue;
  int? maxRecordsCsvUpload;
  String? registeredVisitorsMapDataJsonLink;
  String? arrivedVisitorsMapDataJsonLink;
  bool? createUserForOnsiteVisitor;
  String? connectAppLink;
  String? volunteerAppLink;
  String? smsTitle;
  String? smsDate;
  String? smsVenue;
  String? whatsappNotificationImageUrl;
  String? emailName;
  String? emailDate;
  String? emailVenue;
  bool? standSyncFromGreenCloud;
  bool? allowPresentationSlot;
  bool? allowDemoSlot;
  bool? allowVendorRegistration;
  String? meetingRequestField5;
  int? maxMeetingRequestCount;
  bool? allowMeetingRequest;
  String? invitationPrefix;
  String? supportContactEmail;
  String? supportContactPhone;
  bool? allowConnectFarmerRegister;
  String? eventAdminLoginLeftBannerImage;
  String? eventPrimaryColor;
  String? eventSecondaryColor;
  String? exhibitorRegistrationStartDatetime;
  String? exhibitorRegistrationEndDatetime;
  String? mitraTags;
  bool? eventDaysActive;
  String? razorpayKey;
  String? razorpaySecretKey;
  String? eventHostState;
  String? visitorAppLink;
  bool? showFarmerRegistrationReports;
  String? registerVisitorOccupations;
  bool? allowPreRegister;
  String? connectFarmerRegisterStartDatetime;
  String? connectFarmerRegisterEndDatetime;
  bool? allowVisitorEntryPrintedBadges;
  bool? allowVisitorEntryPrintedForms;
  bool? showOnsiteReports;
  String? mitraDashboardLink;
  String? useMitraCouponLongLinkPrefix;
  String? useMitraCouponShortLinkPrefix;
  String? eventDealName;
  bool? allowMitraRegister;
  String? exhInviteDeeplink;
  bool? allowPrintedFormCodesOnsite;
  bool? allowBadgeCodesAsFormCodes;
  int? maxCouponCodeLimit;
  String? assignTicketDeeplinkPrefix;
  String? fasciaNameLastSubmitDate;
  String? vendorRegisterStartDate;
  String? vendorRegisterEndDate;
  String? vendorRefundDateText;
  String? vendorPowerRazorpayLink;
  String? hallManagerGroupEmail;
  String? minPaidTktCntMitra;
  bool? allowGatePass;
  String? issueGatePassStartDatetime;
  String? issueGatePassEndDatetime;
  String? gatePassSku;
  String? feedbackFormLink;
  String? feedbackFormStartDatetime;
  String? feedbackFormEndDatetime;
  bool? sendProposalExpiredEmail;
  String? gstin;
  String? pan;
  String? sac;
  String? eventOrgInvoiceAddress;
  String? eventOrgInvoiceName;
  String? eventInvoiceState;
  String? extraRequirementSac;
  bool? orgBuyExtraItems;
  bool? orgBuySponsorshipItems;
  bool? isPaidPreRegister;
  bool? isFreePreRegister;
  String? standTcLink;
  String? standTcText;
  bool? allowExhibitorRegistration;
  String? arrivedVisitorCountColumn;
  String? badgeScanCsvRegisterFields;
  String? eventHostCity;
  int? exhibitorAccountType;
  String? exportOnlineExtraRegisteredFields;
  String? exportOnsiteExtraReportFields;
  String? extraOnsiteReportFieldNames;
  String? extraOnsiteReportFields;
  String? extraTktReportFieldNames;
  String? extraTktReportRegisterFields;
  String? regVisitorCountColumn;
  bool? sendSmsNotification;
  bool? sendWhatsappNotification;
  String? appLandingLogo;
  String? appDetailsLogo;
  String? appTicketLogo;
  String? visitorRegisterTcLink;
  String? visitorSupportContactEmail;
  String? visitorSupportContactPhone;
  bool? sendVisitorPreRegisterEmail;
  bool? sendVisitorPreRegisterSms;
  bool? sendVisitorPreRegisterWhatsapp;
  bool? sendVisitorOnsiteRegisterEmail;
  bool? sendVisitorOnsiteRegisterSms;
  bool? sendVisitorOnsiteRegisterWhatsapp;
  String? visitorPreRegisterAdminEmails;
  bool? emailRequiredVisitorSignUp;
  int? id;
  int? userId;
  String? type;
  String? title;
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
  late final double price;
  int? masterEventId;
  String? scheduledEndDate;
  String? registerStartDate;
  String? registerEndDate;
  String? featuredStartDate;
  String? featuredEndDate;
  String? logoCast;
  String? allowedAudience;
  String? aboutHindi;
  String? aboutMarathi;
  String? mediaType;
  String? mediaUrl;
  String? startDate;
  String? endDate;
  String? webinarIds;
  String? eventRegistrationType;
  bool? isPaid;
  bool? membershipRequired;
  String? deletedDatetime;
  int? deletedByUserid;
  String? pavilionId;
  String? subcategoryIds;
  String? invoicePrefix;
  String? receiptPrefix;
  String? eventNameHindi;
  String? eventNameMarathi;
  bool? participationCharges;
  String? eventShortName;
  int? detailVisitorCount;
  String? exhBannerImage;
  String? staticBaseUrl;
  String? emailHeaderImagePath;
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
  int? consecutiveSlotsLimit;
  int? maxSlotsPerDayLimit;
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
  bool? allowOrgSendGuestInvitation;
  bool? allowOrgSendTeamInvitation;
  bool? allowConnectSendGuestInvitation;
  bool? allowConnectSendTeamInvitation;
  bool? allowConnectBuyExtraItems;
  bool? allowConnectScanVisitorBadges;
  String? eventStatus;
  bool? allowExhibitorRegister;
  bool? showExhibitor;
  int? allowToRegister;
  bool? allowEditFasciaName;
  int? allowIssueGatePass;

  bool get showBuyButton {
    if (allowPreRegister == true &&
        isPaidPreRegister == true &&
        allowToRegister == 1) {
      return true;
    }
    return false;
  }

  MyTicketsEventDetails({
    this.eventcode,
    this.eventId,
    this.displayStartDate,
    this.displayEndDate,
    this.registrationStartDate,
    this.registrationEndDate,
    this.orgInviteStartDate,
    this.orgInviteEndDate,
    this.assignTicketAfterPayment,
    this.greenpassMemberFirstOrderDiscount,
    this.orgSendGuestTicketInvitationStartDatetime,
    this.orgSendGuestTicketInvitationEndDatetime,
    this.orgSendTeamTicketInvitationStartDatetime,
    this.orgSendTeamTicketInvitationEndDatetime,
    this.connectSendGuestTicketInvitationStartDatetime,
    this.connectSendGuestTicketInvitationEndDatetime,
    this.connectSendTeamTicketInvitationStartDatetime,
    this.connectSendTeamTicketInvitationEndDatetime,
    this.orgSendGuestTicketInvitation,
    this.connectSendGuestTicketInvitation,
    this.orgSendTeamTicketInvitation,
    this.connectSendTeamTicketInvitation,
    this.connectBuyExtraItems,
    this.connectBuyExtraItemsStartDatetime,
    this.connectBuyExtraItemsEndDatetime,
    this.connectScanVisitorBadges,
    this.connectScanVisitorBadgesStartDatetime,
    this.connectScanVisitorBadgesEndDatetime,
    this.inviteMembershipEndDatetime,
    this.maxRecordsEventCodeScansSync,
    this.maxBadgesInsideVenue,
    this.maxRecordsCsvUpload,
    this.registeredVisitorsMapDataJsonLink,
    this.arrivedVisitorsMapDataJsonLink,
    this.createUserForOnsiteVisitor,
    this.connectAppLink,
    this.volunteerAppLink,
    this.smsTitle,
    this.smsDate,
    this.smsVenue,
    this.whatsappNotificationImageUrl,
    this.emailName,
    this.emailDate,
    this.emailVenue,
    this.standSyncFromGreenCloud,
    this.allowPresentationSlot,
    this.allowDemoSlot,
    this.allowVendorRegistration,
    this.meetingRequestField5,
    this.maxMeetingRequestCount,
    this.allowMeetingRequest,
    this.invitationPrefix,
    this.supportContactEmail,
    this.supportContactPhone,
    this.allowConnectFarmerRegister,
    this.eventAdminLoginLeftBannerImage,
    this.eventPrimaryColor,
    this.eventSecondaryColor,
    this.exhibitorRegistrationStartDatetime,
    this.exhibitorRegistrationEndDatetime,
    this.mitraTags,
    this.eventDaysActive,
    this.razorpayKey,
    this.razorpaySecretKey,
    this.eventHostState,
    this.visitorAppLink,
    this.showFarmerRegistrationReports,
    this.registerVisitorOccupations,
    this.allowPreRegister,
    this.connectFarmerRegisterStartDatetime,
    this.connectFarmerRegisterEndDatetime,
    this.allowVisitorEntryPrintedBadges,
    this.allowVisitorEntryPrintedForms,
    this.showOnsiteReports,
    this.mitraDashboardLink,
    this.useMitraCouponLongLinkPrefix,
    this.useMitraCouponShortLinkPrefix,
    this.eventDealName,
    this.allowMitraRegister,
    this.exhInviteDeeplink,
    this.allowPrintedFormCodesOnsite,
    this.allowBadgeCodesAsFormCodes,
    this.maxCouponCodeLimit,
    this.assignTicketDeeplinkPrefix,
    this.fasciaNameLastSubmitDate,
    this.vendorRegisterStartDate,
    this.vendorRegisterEndDate,
    this.vendorRefundDateText,
    this.vendorPowerRazorpayLink,
    this.hallManagerGroupEmail,
    this.minPaidTktCntMitra,
    this.allowGatePass,
    this.issueGatePassStartDatetime,
    this.issueGatePassEndDatetime,
    this.gatePassSku,
    this.feedbackFormLink,
    this.feedbackFormStartDatetime,
    this.feedbackFormEndDatetime,
    this.sendProposalExpiredEmail,
    this.gstin,
    this.pan,
    this.sac,
    this.eventOrgInvoiceAddress,
    this.eventOrgInvoiceName,
    this.eventInvoiceState,
    this.extraRequirementSac,
    this.orgBuyExtraItems,
    this.orgBuySponsorshipItems,
    this.isPaidPreRegister,
    this.isFreePreRegister,
    this.standTcLink,
    this.standTcText,
    this.allowExhibitorRegistration,
    this.arrivedVisitorCountColumn,
    this.badgeScanCsvRegisterFields,
    this.eventHostCity,
    this.exhibitorAccountType,
    this.exportOnlineExtraRegisteredFields,
    this.exportOnsiteExtraReportFields,
    this.extraOnsiteReportFieldNames,
    this.extraOnsiteReportFields,
    this.extraTktReportFieldNames,
    this.extraTktReportRegisterFields,
    this.regVisitorCountColumn,
    this.sendSmsNotification,
    this.sendWhatsappNotification,
    this.appLandingLogo,
    this.appDetailsLogo,
    this.appTicketLogo,
    this.visitorRegisterTcLink,
    this.visitorSupportContactEmail,
    this.visitorSupportContactPhone,
    this.sendVisitorPreRegisterEmail,
    this.sendVisitorPreRegisterSms,
    this.sendVisitorPreRegisterWhatsapp,
    this.sendVisitorOnsiteRegisterEmail,
    this.sendVisitorOnsiteRegisterSms,
    this.sendVisitorOnsiteRegisterWhatsapp,
    this.visitorPreRegisterAdminEmails,
    this.emailRequiredVisitorSignUp,
    this.id,
    this.userId,
    this.type,
    this.title,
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
    required this.price,
    this.masterEventId,
    this.scheduledEndDate,
    this.registerStartDate,
    this.registerEndDate,
    this.featuredStartDate,
    this.featuredEndDate,
    this.logoCast,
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
    this.invoicePrefix,
    this.receiptPrefix,
    this.eventNameHindi,
    this.eventNameMarathi,
    this.participationCharges,
    this.eventShortName,
    this.detailVisitorCount,
    this.exhBannerImage,
    this.staticBaseUrl,
    this.emailHeaderImagePath,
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
    this.allowOrgSendGuestInvitation,
    this.allowOrgSendTeamInvitation,
    this.allowConnectSendGuestInvitation,
    this.allowConnectSendTeamInvitation,
    this.allowConnectBuyExtraItems,
    this.allowConnectScanVisitorBadges,
    this.eventStatus,
    this.allowExhibitorRegister,
    this.showExhibitor,
    this.allowToRegister,
    this.allowEditFasciaName,
    this.allowIssueGatePass,
  });

  MyTicketsEventDetails.fromJson(Map<String, dynamic> json) {
    eventcode = json['eventcode'];
    eventId = json['event_id'];
    displayStartDate = json['display_start_date'];
    displayEndDate = json['display_end_date'];
    registrationStartDate = json['registration_start_date'];
    registrationEndDate = json['registration_end_date'];
    orgInviteStartDate = json['org_invite_start_date'];
    orgInviteEndDate = json['org_invite_end_date'];
    assignTicketAfterPayment = json['assign_ticket_after_payment'];
    greenpassMemberFirstOrderDiscount =
        json['greenpass_member_first_order_discount'];
    orgSendGuestTicketInvitationStartDatetime =
        json['org_send_guest_ticket_invitation_start_datetime'];
    orgSendGuestTicketInvitationEndDatetime =
        json['org_send_guest_ticket_invitation_end_datetime'];
    orgSendTeamTicketInvitationStartDatetime =
        json['org_send_team_ticket_invitation_start_datetime'];
    orgSendTeamTicketInvitationEndDatetime =
        json['org_send_team_ticket_invitation_end_datetime'];
    connectSendGuestTicketInvitationStartDatetime =
        json['connect_send_guest_ticket_invitation_start_datetime'];
    connectSendGuestTicketInvitationEndDatetime =
        json['connect_send_guest_ticket_invitation_end_datetime'];
    connectSendTeamTicketInvitationStartDatetime =
        json['connect_send_team_ticket_invitation_start_datetime'];
    connectSendTeamTicketInvitationEndDatetime =
        json['connect_send_team_ticket_invitation_end_datetime'];
    orgSendGuestTicketInvitation = json['org_send_guest_ticket_invitation'];
    connectSendGuestTicketInvitation =
        json['connect_send_guest_ticket_invitation'];
    orgSendTeamTicketInvitation = json['org_send_team_ticket_invitation'];
    connectSendTeamTicketInvitation =
        json['connect_send_team_ticket_invitation'];
    connectBuyExtraItems = json['connect_buy_extra_items'];
    connectBuyExtraItemsStartDatetime =
        json['connect_buy_extra_items_start_datetime'];
    connectBuyExtraItemsEndDatetime =
        json['connect_buy_extra_items_end_datetime'];
    connectScanVisitorBadges = json['connect_scan_visitor_badges'];
    connectScanVisitorBadgesStartDatetime =
        json['connect_scan_visitor_badges_start_datetime'];
    connectScanVisitorBadgesEndDatetime =
        json['connect_scan_visitor_badges_end_datetime'];
    inviteMembershipEndDatetime = json['invite_membership_end_datetime'];
    maxRecordsEventCodeScansSync = json['max_records_event_code_scans_sync'];
    maxBadgesInsideVenue = json['max_badges_inside_venue'];
    maxRecordsCsvUpload = json['max_records_csv_upload'];
    registeredVisitorsMapDataJsonLink =
        json['registered_visitors_map_data_json_link'];
    arrivedVisitorsMapDataJsonLink =
        json['arrived_visitors_map_data_json_link'];
    createUserForOnsiteVisitor = json['create_user_for_onsite_visitor'];
    connectAppLink = json['connect_app_link'];
    volunteerAppLink = json['volunteer_app_link'];
    smsTitle = json['sms_title'];
    smsDate = json['sms_date'];
    smsVenue = json['sms_venue'];
    whatsappNotificationImageUrl = json['whatsapp_notification_image_url'];
    emailName = json['email_name'];
    emailDate = json['email_date'];
    emailVenue = json['email_venue'];
    standSyncFromGreenCloud = json['stand_sync_from_green_cloud'];
    allowPresentationSlot = json['allow_presentation_slot'];
    allowDemoSlot = json['allow_demo_slot'];
    allowVendorRegistration = json['allow_vendor_registration'];
    meetingRequestField5 = json['meeting_request_field5'];
    maxMeetingRequestCount = json['max_meeting_request_count'];
    allowMeetingRequest = json['allow_meeting_request'];
    invitationPrefix = json['invitation_prefix'];
    supportContactEmail = json['support_contact_email'];
    supportContactPhone = json['support_contact_phone'];
    allowConnectFarmerRegister = json['allow_connect_farmer_register'];
    eventAdminLoginLeftBannerImage =
        json['event_admin_login_left_banner_image'];
    eventPrimaryColor = json['event_primary_color'];
    eventSecondaryColor = json['event_secondary_color'];
    exhibitorRegistrationStartDatetime =
        json['exhibitor_registration_start_datetime'];
    exhibitorRegistrationEndDatetime =
        json['exhibitor_registration_end_datetime'];
    mitraTags = json['mitra_tags'];
    eventDaysActive = json['event_days_active'];
    razorpayKey = json['razorpay_key'];
    razorpaySecretKey = json['razorpay_secret_key'];
    eventHostState = json['event_host_state'];
    visitorAppLink = json['visitor_app_link'];
    showFarmerRegistrationReports = json['show_farmer_registration_reports'];
    registerVisitorOccupations = json['register_visitor_occupations'];
    allowPreRegister = json['allow_pre_register'];
    connectFarmerRegisterStartDatetime =
        json['connect_farmer_register_start_datetime'];
    connectFarmerRegisterEndDatetime =
        json['connect_farmer_register_end_datetime'];
    allowVisitorEntryPrintedBadges = json['allow_visitor_entry_printed_badges'];
    allowVisitorEntryPrintedForms = json['allow_visitor_entry_printed_forms'];
    showOnsiteReports = json['show_onsite_reports'];
    mitraDashboardLink = json['mitra_dashboard_link'];
    useMitraCouponLongLinkPrefix = json['use_mitra_coupon_long_link_prefix'];
    useMitraCouponShortLinkPrefix = json['use_mitra_coupon_short_link_prefix'];
    eventDealName = json['event_deal_name'];
    allowMitraRegister = json['allow_mitra_register'];
    exhInviteDeeplink = json['exh_invite_deeplink'];
    allowPrintedFormCodesOnsite = json['allow_printed_form_codes_onsite'];
    allowBadgeCodesAsFormCodes = json['allow_badge_codes_as_form_codes'];
    maxCouponCodeLimit = json['max_coupon_code_limit'];
    assignTicketDeeplinkPrefix = json['assign_ticket_deeplink_prefix'];
    fasciaNameLastSubmitDate = json['fascia_name_last_submit_date'];
    vendorRegisterStartDate = json['vendor_register_start_date'];
    vendorRegisterEndDate = json['vendor_register_end_date'];
    vendorRefundDateText = json['vendor_refund_date_text'];
    vendorPowerRazorpayLink = json['vendor_power_razorpay_link'];
    hallManagerGroupEmail = json['hall_manager_group_email'];
    minPaidTktCntMitra = json['min_paid_tkt_cnt_mitra'];
    allowGatePass = json['allow_gate_pass'];
    issueGatePassStartDatetime = json['issue_gate_pass_start_datetime'];
    issueGatePassEndDatetime = json['issue_gate_pass_end_datetime'];
    gatePassSku = json['gate_pass_sku'];
    feedbackFormLink = json['feedback_form_link'];
    feedbackFormStartDatetime = json['feedback_form_start_datetime'];
    feedbackFormEndDatetime = json['feedback_form_end_datetime'];
    sendProposalExpiredEmail = json['send_proposal_expired_email'];
    gstin = json['gstin'];
    pan = json['pan'];
    sac = json['sac'];
    eventOrgInvoiceAddress = json['event_org_invoice_address'];
    eventOrgInvoiceName = json['event_org_invoice_name'];
    eventInvoiceState = json['event_invoice_state'];
    extraRequirementSac = json['extra_requirement_sac'];
    orgBuyExtraItems = json['org_buy_extra_items'];
    orgBuySponsorshipItems = json['org_buy_sponsorship_items'];
    isPaidPreRegister = json['is_paid_pre_register'];
    isFreePreRegister = json['is_free_pre_register'];
    standTcLink = json['stand_tc_link'];
    standTcText = json['stand_tc_text'];
    allowExhibitorRegistration = json['allow_exhibitor_registration'];
    arrivedVisitorCountColumn = json['arrived_visitor_count_column'];
    badgeScanCsvRegisterFields = json['badge_scan_csv_register_fields'];
    eventHostCity = json['event_host_city'];
    exhibitorAccountType = json['exhibitor_account_type'];
    exportOnlineExtraRegisteredFields =
        json['export_online_extra_registered_fields'];
    exportOnsiteExtraReportFields = json['export_onsite_extra_report_fields'];
    extraOnsiteReportFieldNames = json['extra_onsite_report_field_names'];
    extraOnsiteReportFields = json['extra_onsite_report_fields'];
    extraTktReportFieldNames = json['extra_tkt_report_field_names'];
    extraTktReportRegisterFields = json['extra_tkt_report_register_fields'];
    regVisitorCountColumn = json['reg_visitor_count_column'];
    sendSmsNotification = json['send_sms_notification'];
    sendWhatsappNotification = json['send_whatsapp_notification'];
    appLandingLogo = json['app_landing_logo'];
    appDetailsLogo = json['app_details_logo'];
    appTicketLogo = json['app_ticket_logo'];
    visitorRegisterTcLink = json['visitor_register_tc_link'];
    visitorSupportContactEmail = json['visitor_support_contact_email'];
    visitorSupportContactPhone = json['visitor_support_contact_phone'];
    sendVisitorPreRegisterEmail = json['send_visitor_pre_register_email'];
    sendVisitorPreRegisterSms = json['send_visitor_pre_register_sms'];
    sendVisitorPreRegisterWhatsapp = json['send_visitor_pre_register_whatsapp'];
    sendVisitorOnsiteRegisterEmail = json['send_visitor_onsite_register_email'];
    sendVisitorOnsiteRegisterSms = json['send_visitor_onsite_register_sms'];
    sendVisitorOnsiteRegisterWhatsapp =
        json['send_visitor_onsite_register_whatsapp'];
    visitorPreRegisterAdminEmails = json['visitor_pre_register_admin_emails'];
    emailRequiredVisitorSignUp = json['email_required_visitor_sign_up'];
    id = json['id'];
    userId = json['user_id'];
    type = json['type'];
    title = json['title'];
    about = json['about'];
    scheduledDate = json['scheduled_date'];
    scheduledTime = json['scheduled_time'];
    duration = json['duration'];
    language = json['language'];
    website = json['website'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    imagePath = json['image_path'];
    isDeleted = json['is_deleted'];
    status = json['status'];
    meetingLink = json['meeting_link'];
    meetingId = json['meeting_id'];
    meetingPassword = json['meeting_password'];
    nature = json['nature'];
    shareLink = json['share_link'];
    audienceSize = json['audience_size'];
    featured = json['featured'];
    featuredNote = json['featured_note'];
    imagePathMedium = json['image_path_medium'];
    imagePathSmall = json['image_path_small'];
    price = json['price'] ?? 0;
    masterEventId = json['master_event_id'];
    scheduledEndDate = json['scheduled_end_date'];
    registerStartDate = json['register_start_date'];
    registerEndDate = json['register_end_date'];
    featuredStartDate = json['featured_start_date'];
    featuredEndDate = json['featured_end_date'];
    logoCast = json['logo_cast'];
    allowedAudience = json['allowed_audience'];
    aboutHindi = json['about_hindi'];
    aboutMarathi = json['about_marathi'];
    mediaType = json['media_type'];
    mediaUrl = json['media_url'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    webinarIds = json['webinar_ids'];
    eventRegistrationType = json['event_registration_type'];
    isPaid = json['is_paid'];
    membershipRequired = json['membership_required'];
    deletedDatetime = json['deleted_datetime'];
    deletedByUserid = json['deleted_by_userid'];
    pavilionId = json['pavilion_id'];
    subcategoryIds = json['subcategory_ids'];
    invoicePrefix = json['invoice_prefix'];
    receiptPrefix = json['receipt_prefix'];
    eventNameHindi = json['event_name_hindi'];
    eventNameMarathi = json['event_name_marathi'];
    participationCharges = json['participation_charges'];
    eventShortName = json['event_short_name'];
    detailVisitorCount = json['detail_visitor_count'];
    exhBannerImage = json['exh_banner_image'];
    staticBaseUrl = json['static_base_url'];
    emailHeaderImagePath = json['email_header_image_path'];
    isOffline = json['is_offline'];
    hasStalls = json['has_stalls'];
    quizFormUrl = json['quiz_form_url'];
    quizFormSubmitSummaryUrl = json['quiz_form_submit_summary_url'];
    surveyFormUrl = json['survey_form_url'];
    surveyFormSubmitSummaryUrl = json['survey_form_submit_summary_url'];
    pollFormUrl = json['poll_form_url'];
    pollFormSubmitSummaryUrl = json['poll_form_submit_summary_url'];
    videoUrl = json['video_url'];
    whatsappReminderSentUserCount = json['whatsapp_reminder_sent_user_count'];
    eventCalenderImage = json['event_calender_image'];
    imageMaxColor = json['image_max_color'];
    categoryIds = json['category_ids'];
    rescheduledImageUrl = json['rescheduled_image_url'];
    originalMediaUrl = json['original_media_url'];
    catalogueStartDate = json['catalogue_start_date'];
    catalogueEndDate = json['catalogue_end_date'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    address = json['address'];
    mapImageUrl = json['map_image_url'];
    layoutLink = json['layout_link'];
    eventNotes = json['event_notes'];
    consecutiveSlotsLimit = json['consecutive_slots_limit'];
    maxSlotsPerDayLimit = json['max_slots_per_day_limit'];
    aboutKannada = json['about_kannada'];
    aboutGujarati = json['about_gujarati'];
    aboutTelugu = json['about_telugu'];
    aboutTamil = json['about_tamil'];
    aboutPunjabi = json['about_punjabi'];
    aboutBengali = json['about_bengali'];
    aboutMalayalam = json['about_malayalam'];
    aboutOriya = json['about_oriya'];
    addressMarathi = json['address_marathi'];
    addressHindi = json['address_hindi'];
    addressKannada = json['address_kannada'];
    addressGujarati = json['address_gujarati'];
    addressTelugu = json['address_telugu'];
    addressTamil = json['address_tamil'];
    addressPunjabi = json['address_punjabi'];
    addressBengali = json['address_bengali'];
    addressMalayalam = json['address_malayalam'];
    addressOriya = json['address_oriya'];
    emailFooterImagePath = json['email_footer_image_path'];
    emailRegards = json['email_regards'];
    allowToAddHistoryAfterTicketAssign =
        json['allow_to_add_history_after_ticket_assign'];
    isDigital = json['is_digital'];
    eventBrochureLink = json['event_brochure_link'];
    eventDashboardLogoWhite = json['event_dashboard_logo_white'];
    eventDashboardLogoColor = json['event_dashboard_logo_color'];
    paymentFlowLogoWhite = json['payment_flow_logo_white'];
    ticketShortlinkPrefix = json['ticket_shortlink_prefix'];
    syncLayoutStand = json['sync_layout_stand'];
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
    allowToRegister = json['allow_to_register'];
    allowEditFasciaName = json['allow_edit_fascia_name'];
    allowIssueGatePass = json['allow_issue_gate_pass'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['eventcode'] = eventcode;
    data['event_id'] = eventId;
    data['display_start_date'] = displayStartDate;
    data['display_end_date'] = displayEndDate;
    data['registration_start_date'] = registrationStartDate;
    data['registration_end_date'] = registrationEndDate;
    data['org_invite_start_date'] = orgInviteStartDate;
    data['org_invite_end_date'] = orgInviteEndDate;
    data['assign_ticket_after_payment'] = assignTicketAfterPayment;
    data['greenpass_member_first_order_discount'] =
        greenpassMemberFirstOrderDiscount;
    data['org_send_guest_ticket_invitation_start_datetime'] =
        orgSendGuestTicketInvitationStartDatetime;
    data['org_send_guest_ticket_invitation_end_datetime'] =
        orgSendGuestTicketInvitationEndDatetime;
    data['org_send_team_ticket_invitation_start_datetime'] =
        orgSendTeamTicketInvitationStartDatetime;
    data['org_send_team_ticket_invitation_end_datetime'] =
        orgSendTeamTicketInvitationEndDatetime;
    data['connect_send_guest_ticket_invitation_start_datetime'] =
        connectSendGuestTicketInvitationStartDatetime;
    data['connect_send_guest_ticket_invitation_end_datetime'] =
        connectSendGuestTicketInvitationEndDatetime;
    data['connect_send_team_ticket_invitation_start_datetime'] =
        connectSendTeamTicketInvitationStartDatetime;
    data['connect_send_team_ticket_invitation_end_datetime'] =
        connectSendTeamTicketInvitationEndDatetime;
    data['org_send_guest_ticket_invitation'] = orgSendGuestTicketInvitation;
    data['connect_send_guest_ticket_invitation'] =
        connectSendGuestTicketInvitation;
    data['org_send_team_ticket_invitation'] = orgSendTeamTicketInvitation;
    data['connect_send_team_ticket_invitation'] =
        connectSendTeamTicketInvitation;
    data['connect_buy_extra_items'] = connectBuyExtraItems;
    data['connect_buy_extra_items_start_datetime'] =
        connectBuyExtraItemsStartDatetime;
    data['connect_buy_extra_items_end_datetime'] =
        connectBuyExtraItemsEndDatetime;
    data['connect_scan_visitor_badges'] = connectScanVisitorBadges;
    data['connect_scan_visitor_badges_start_datetime'] =
        connectScanVisitorBadgesStartDatetime;
    data['connect_scan_visitor_badges_end_datetime'] =
        connectScanVisitorBadgesEndDatetime;
    data['invite_membership_end_datetime'] = inviteMembershipEndDatetime;
    data['max_records_event_code_scans_sync'] = maxRecordsEventCodeScansSync;
    data['max_badges_inside_venue'] = maxBadgesInsideVenue;
    data['max_records_csv_upload'] = maxRecordsCsvUpload;
    data['registered_visitors_map_data_json_link'] =
        registeredVisitorsMapDataJsonLink;
    data['arrived_visitors_map_data_json_link'] =
        arrivedVisitorsMapDataJsonLink;
    data['create_user_for_onsite_visitor'] = createUserForOnsiteVisitor;
    data['connect_app_link'] = connectAppLink;
    data['volunteer_app_link'] = volunteerAppLink;
    data['sms_title'] = smsTitle;
    data['sms_date'] = smsDate;
    data['sms_venue'] = smsVenue;
    data['whatsapp_notification_image_url'] = whatsappNotificationImageUrl;
    data['email_name'] = emailName;
    data['email_date'] = emailDate;
    data['email_venue'] = emailVenue;
    data['stand_sync_from_green_cloud'] = standSyncFromGreenCloud;
    data['allow_presentation_slot'] = allowPresentationSlot;
    data['allow_demo_slot'] = allowDemoSlot;
    data['allow_vendor_registration'] = allowVendorRegistration;
    data['meeting_request_field5'] = meetingRequestField5;
    data['max_meeting_request_count'] = maxMeetingRequestCount;
    data['allow_meeting_request'] = allowMeetingRequest;
    data['invitation_prefix'] = invitationPrefix;
    data['support_contact_email'] = supportContactEmail;
    data['support_contact_phone'] = supportContactPhone;
    data['allow_connect_farmer_register'] = allowConnectFarmerRegister;
    data['event_admin_login_left_banner_image'] =
        eventAdminLoginLeftBannerImage;
    data['event_primary_color'] = eventPrimaryColor;
    data['event_secondary_color'] = eventSecondaryColor;
    data['exhibitor_registration_start_datetime'] =
        exhibitorRegistrationStartDatetime;
    data['exhibitor_registration_end_datetime'] =
        exhibitorRegistrationEndDatetime;
    data['mitra_tags'] = mitraTags;
    data['event_days_active'] = eventDaysActive;
    data['razorpay_key'] = razorpayKey;
    data['razorpay_secret_key'] = razorpaySecretKey;
    data['event_host_state'] = eventHostState;
    data['visitor_app_link'] = visitorAppLink;
    data['show_farmer_registration_reports'] = showFarmerRegistrationReports;
    data['register_visitor_occupations'] = registerVisitorOccupations;
    data['allow_pre_register'] = allowPreRegister;
    data['connect_farmer_register_start_datetime'] =
        connectFarmerRegisterStartDatetime;
    data['connect_farmer_register_end_datetime'] =
        connectFarmerRegisterEndDatetime;
    data['allow_visitor_entry_printed_badges'] = allowVisitorEntryPrintedBadges;
    data['allow_visitor_entry_printed_forms'] = allowVisitorEntryPrintedForms;
    data['show_onsite_reports'] = showOnsiteReports;
    data['mitra_dashboard_link'] = mitraDashboardLink;
    data['use_mitra_coupon_long_link_prefix'] = useMitraCouponLongLinkPrefix;
    data['use_mitra_coupon_short_link_prefix'] = useMitraCouponShortLinkPrefix;
    data['event_deal_name'] = eventDealName;
    data['allow_mitra_register'] = allowMitraRegister;
    data['exh_invite_deeplink'] = exhInviteDeeplink;
    data['allow_printed_form_codes_onsite'] = allowPrintedFormCodesOnsite;
    data['allow_badge_codes_as_form_codes'] = allowBadgeCodesAsFormCodes;
    data['max_coupon_code_limit'] = maxCouponCodeLimit;
    data['assign_ticket_deeplink_prefix'] = assignTicketDeeplinkPrefix;
    data['fascia_name_last_submit_date'] = fasciaNameLastSubmitDate;
    data['vendor_register_start_date'] = vendorRegisterStartDate;
    data['vendor_register_end_date'] = vendorRegisterEndDate;
    data['vendor_refund_date_text'] = vendorRefundDateText;
    data['vendor_power_razorpay_link'] = vendorPowerRazorpayLink;
    data['hall_manager_group_email'] = hallManagerGroupEmail;
    data['min_paid_tkt_cnt_mitra'] = minPaidTktCntMitra;
    data['allow_gate_pass'] = allowGatePass;
    data['issue_gate_pass_start_datetime'] = issueGatePassStartDatetime;
    data['issue_gate_pass_end_datetime'] = issueGatePassEndDatetime;
    data['gate_pass_sku'] = gatePassSku;
    data['feedback_form_link'] = feedbackFormLink;
    data['feedback_form_start_datetime'] = feedbackFormStartDatetime;
    data['feedback_form_end_datetime'] = feedbackFormEndDatetime;
    data['send_proposal_expired_email'] = sendProposalExpiredEmail;
    data['gstin'] = gstin;
    data['pan'] = pan;
    data['sac'] = sac;
    data['event_org_invoice_address'] = eventOrgInvoiceAddress;
    data['event_org_invoice_name'] = eventOrgInvoiceName;
    data['event_invoice_state'] = eventInvoiceState;
    data['extra_requirement_sac'] = extraRequirementSac;
    data['org_buy_extra_items'] = orgBuyExtraItems;
    data['org_buy_sponsorship_items'] = orgBuySponsorshipItems;
    data['is_paid_pre_register'] = isPaidPreRegister;
    data['is_free_pre_register'] = isFreePreRegister;
    data['stand_tc_link'] = standTcLink;
    data['stand_tc_text'] = standTcText;
    data['allow_exhibitor_registration'] = allowExhibitorRegistration;
    data['arrived_visitor_count_column'] = arrivedVisitorCountColumn;
    data['badge_scan_csv_register_fields'] = badgeScanCsvRegisterFields;
    data['event_host_city'] = eventHostCity;
    data['exhibitor_account_type'] = exhibitorAccountType;
    data['export_online_extra_registered_fields'] =
        exportOnlineExtraRegisteredFields;
    data['export_onsite_extra_report_fields'] = exportOnsiteExtraReportFields;
    data['extra_onsite_report_field_names'] = extraOnsiteReportFieldNames;
    data['extra_onsite_report_fields'] = extraOnsiteReportFields;
    data['extra_tkt_report_field_names'] = extraTktReportFieldNames;
    data['extra_tkt_report_register_fields'] = extraTktReportRegisterFields;
    data['reg_visitor_count_column'] = regVisitorCountColumn;
    data['send_sms_notification'] = sendSmsNotification;
    data['send_whatsapp_notification'] = sendWhatsappNotification;
    data['app_landing_logo'] = appLandingLogo;
    data['app_details_logo'] = appDetailsLogo;
    data['app_ticket_logo'] = appTicketLogo;
    data['visitor_register_tc_link'] = visitorRegisterTcLink;
    data['visitor_support_contact_email'] = visitorSupportContactEmail;
    data['visitor_support_contact_phone'] = visitorSupportContactPhone;
    data['send_visitor_pre_register_email'] = sendVisitorPreRegisterEmail;
    data['send_visitor_pre_register_sms'] = sendVisitorPreRegisterSms;
    data['send_visitor_pre_register_whatsapp'] = sendVisitorPreRegisterWhatsapp;
    data['send_visitor_onsite_register_email'] = sendVisitorOnsiteRegisterEmail;
    data['send_visitor_onsite_register_sms'] = sendVisitorOnsiteRegisterSms;
    data['send_visitor_onsite_register_whatsapp'] =
        sendVisitorOnsiteRegisterWhatsapp;
    data['visitor_pre_register_admin_emails'] = visitorPreRegisterAdminEmails;
    data['email_required_visitor_sign_up'] = emailRequiredVisitorSignUp;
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
    data['featured_start_date'] = featuredStartDate;
    data['featured_end_date'] = featuredEndDate;
    data['logo_cast'] = logoCast;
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
    data['invoice_prefix'] = invoicePrefix;
    data['receipt_prefix'] = receiptPrefix;
    data['event_name_hindi'] = eventNameHindi;
    data['event_name_marathi'] = eventNameMarathi;
    data['participation_charges'] = participationCharges;
    data['event_short_name'] = eventShortName;
    data['detail_visitor_count'] = detailVisitorCount;
    data['exh_banner_image'] = exhBannerImage;
    data['static_base_url'] = staticBaseUrl;
    data['email_header_image_path'] = emailHeaderImagePath;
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
    data['allow_to_register'] = allowToRegister;
    data['allow_edit_fascia_name'] = allowEditFasciaName;
    data['allow_issue_gate_pass'] = allowIssueGatePass;
    return data;
  }
}

enum TicketType {
  single,
  multi,
}
