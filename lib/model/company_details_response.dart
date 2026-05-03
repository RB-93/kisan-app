class CompanyDetailsResponse {
  String? responseCode;
  String? message;
  String? success;
  CompanyDetails? data;
  int? count;
  int? timeInMillis;

  CompanyDetailsResponse({
    this.responseCode,
    this.message,
    this.success,
    this.data,
    this.count,
    this.timeInMillis,
  });

  CompanyDetailsResponse.fromJson(Map<String, dynamic> json) {
    responseCode = json['response_code'];
    message = json['message'];
    success = json['success'];
    data = json['data'] != null ? CompanyDetails.fromJson(json['data']) : null;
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

class CompanyDetails {
  String? id;
  String? about;
  int? accountType;
  String? address1;
  String? address2;
  String? address3;
  String? city;
  String? state;
  String? pin;
  String? country;
  String? landLine;
  String? mobile1;
  String? mobile2;
  String? email;
  String? website;
  String? longitude;
  String? latitude;
  String? designation;
  String? occupation;
  String? occupationOther;
  String? gender;
  String? avatar;
  String? registrationType;
  String? createdOn;
  String? lastModifiedOn;
  int? createdById;
  int? lastModifiedById;
  int? userId;
  String? contactFirstName;
  String? contactLastName;
  String? interestOther;
  bool? isEmailVerified;
  bool? isMobileVerified;
  String? location;
  String? ssoId;
  String? imageBigthumbUrl;
  String? imageSmallthumbUrl;
  String? imageUrl;
  String? organisationName;
  String? email2;
  bool? visitedKisan;
  String? source;
  bool? hasPaid;
  bool? kisanNetStatus;
  String? gstin;
  String? lastActiveDatetime;
  String? tehsil;
  String? lastSmsStatus;
  bool? whatsappStatus;
  String? tags;
  bool? isDnd;
  String? emailSource;
  String? mobileSource;
  String? lastLoginAppType;
  String? imageMaxColor;
  String? imageMinColor;
  String? countryCode;
  String? brandnameMarathi;
  String? brandnameHindi;
  String? aboutMarathi;
  String? aboutHindi;
  String? dealerWebsite;
  String? coverMediaId;
  String? brandname;
  String? purpose;
  bool? whatsappOptInStatus;
  String? brandnameKannada;
  String? brandnameGujarati;
  String? brandnameTelugu;
  String? brandnameTamil;
  String? brandnamePunjabi;
  String? aboutKannada;
  String? aboutGujarati;
  String? aboutTelugu;
  String? aboutTamil;
  String? aboutPunjabi;
  String? brandnameBengali;
  String? brandnameMalayalam;
  String? brandnameOriya;
  String? aboutBengali;
  String? aboutMalayalam;
  String? aboutOriya;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  bool? liked;
  String? mediaType;
  String? zoomMeetingId;
  String? zoomMeetingPassword;
  String? zoomMeetingAllowedAudience;
  bool? isMeetingStarted;
  List<Assets>? assets;
  List<Assets>? images;
  List<Assets>? video;
  List<Assets>? brouchers;
  List<Products>? products;
  String? brandnameLanguage;
  String? aboutLanguage;
  int? eventMeetingRequestStatus;
  bool? allowMeetingRequest;
  int? maxMeetingRequestCount;
  int? usedMeetingRequestCount;
  int? balanceMeetingRequestCount;

  CompanyDetails({
    this.id,
    this.about,
    this.accountType,
    this.address1,
    this.address2,
    this.address3,
    this.city,
    this.state,
    this.pin,
    this.country,
    this.landLine,
    this.mobile1,
    this.mobile2,
    this.email,
    this.website,
    this.longitude,
    this.latitude,
    this.designation,
    this.occupation,
    this.occupationOther,
    this.gender,
    this.avatar,
    this.registrationType,
    this.createdOn,
    this.lastModifiedOn,
    this.createdById,
    this.lastModifiedById,
    this.userId,
    this.contactFirstName,
    this.contactLastName,
    this.interestOther,
    this.isEmailVerified,
    this.isMobileVerified,
    this.location,
    this.ssoId,
    this.imageBigthumbUrl,
    this.imageSmallthumbUrl,
    this.imageUrl,
    this.organisationName,
    this.email2,
    this.visitedKisan,
    this.source,
    this.hasPaid,
    this.kisanNetStatus,
    this.gstin,
    this.lastActiveDatetime,
    this.tehsil,
    this.lastSmsStatus,
    this.whatsappStatus,
    this.tags,
    this.isDnd,
    this.emailSource,
    this.mobileSource,
    this.lastLoginAppType,
    this.imageMaxColor,
    this.imageMinColor,
    this.countryCode,
    this.brandnameMarathi,
    this.brandnameHindi,
    this.aboutMarathi,
    this.aboutHindi,
    this.dealerWebsite,
    this.coverMediaId,
    this.brandname,
    this.purpose,
    this.whatsappOptInStatus,
    this.brandnameKannada,
    this.brandnameGujarati,
    this.brandnameTelugu,
    this.brandnameTamil,
    this.brandnamePunjabi,
    this.aboutKannada,
    this.aboutGujarati,
    this.aboutTelugu,
    this.aboutTamil,
    this.aboutPunjabi,
    this.brandnameBengali,
    this.brandnameMalayalam,
    this.brandnameOriya,
    this.aboutBengali,
    this.aboutMalayalam,
    this.aboutOriya,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.liked,
    this.mediaType,
    this.zoomMeetingId,
    this.zoomMeetingPassword,
    this.zoomMeetingAllowedAudience,
    this.isMeetingStarted,
    this.assets,
    this.images,
    this.video,
    this.brouchers,
    this.products,
    this.brandnameLanguage,
    this.aboutLanguage,
    this.eventMeetingRequestStatus,
    this.allowMeetingRequest,
    this.maxMeetingRequestCount,
    this.usedMeetingRequestCount,
    this.balanceMeetingRequestCount,
  });

  CompanyDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    about = json['about'];
    accountType = json['account_type'];
    address1 = json['address1'];
    address2 = json['address2'];
    address3 = json['address3'];
    city = json['city'];
    state = json['state'];
    pin = json['pin'];
    country = json['country'];
    landLine = json['land_line'];
    mobile1 = json['mobile1'];
    mobile2 = json['mobile2'];
    email = json['email'];
    website = json['website'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    designation = json['designation'];
    occupation = json['occupation'];
    occupationOther = json['occupation_other'];
    gender = json['gender'];
    avatar = json['avatar'];
    registrationType = json['registration_type'];
    createdOn = json['created_on'];
    lastModifiedOn = json['last_modified_on'];
    createdById = json['created_by_id'];
    lastModifiedById = json['last_modified_by_id'];
    userId = json['user_id'];
    contactFirstName = json['contact_first_name'];
    contactLastName = json['contact_last_name'];
    interestOther = json['interest_other'];
    isEmailVerified = json['is_email_verified'];
    isMobileVerified = json['is_mobile_verified'];
    location = json['location'];
    ssoId = json['sso_id'];
    imageBigthumbUrl = json['image_bigthumb_url'];
    imageSmallthumbUrl = json['image_smallthumb_url'];
    imageUrl = json['image_url'];
    organisationName = json['organisation_name'];
    email2 = json['email2'];
    visitedKisan = json['visited_kisan'];
    source = json['source'];
    hasPaid = json['has_paid'];
    kisanNetStatus = json['kisan_net_status'];
    gstin = json['gstin'];
    lastActiveDatetime = json['last_active_datetime'];
    tehsil = json['tehsil'];
    lastSmsStatus = json['last_sms_status'];
    whatsappStatus = json['whatsapp_status'];
    tags = json['tags'];
    isDnd = json['is_dnd'];
    emailSource = json['email_source'];
    mobileSource = json['mobile_source'];
    lastLoginAppType = json['last_login_app_type'];
    imageMaxColor = json['image_max_color'];
    imageMinColor = json['image_min_color'];
    countryCode = json['country_code'];
    brandnameMarathi = json['brandname_marathi'];
    brandnameHindi = json['brandname_hindi'];
    aboutMarathi = json['about_marathi'];
    aboutHindi = json['about_hindi'];
    dealerWebsite = json['dealer_website'];
    coverMediaId = json['cover_media_id'];
    brandname = json['brandname'];
    purpose = json['purpose'];
    whatsappOptInStatus = json['whatsapp_opt_in_status'];
    brandnameKannada = json['brandname_kannada'];
    brandnameGujarati = json['brandname_gujarati'];
    brandnameTelugu = json['brandname_telugu'];
    brandnameTamil = json['brandname_tamil'];
    brandnamePunjabi = json['brandname_punjabi'];
    aboutKannada = json['about_kannada'];
    aboutGujarati = json['about_gujarati'];
    aboutTelugu = json['about_telugu'];
    aboutTamil = json['about_tamil'];
    aboutPunjabi = json['about_punjabi'];
    brandnameBengali = json['brandname_bengali'];
    brandnameMalayalam = json['brandname_malayalam'];
    brandnameOriya = json['brandname_oriya'];
    aboutBengali = json['about_bengali'];
    aboutMalayalam = json['about_malayalam'];
    aboutOriya = json['about_oriya'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    liked = json['liked'];
    mediaType = json['media_type'];
    zoomMeetingId = json['zoom_meeting_id'];
    zoomMeetingPassword = json['zoom_meeting_password'];
    zoomMeetingAllowedAudience = json['zoom_meeting_allowed_audience'];
    isMeetingStarted = json['is_meeting_started'];
    if (json['assets'] != null) {
      assets = <Assets>[];
      json['assets'].forEach((v) {
        assets!.add(Assets.fromJson(v));
      });
    }
    if (json['images'] != null) {
      images = <Assets>[];
      json['images'].forEach((v) {
        images!.add(Assets.fromJson(v));
      });
    }
    if (json['video'] != null) {
      video = <Assets>[];
      json['video'].forEach((v) {
        video!.add(Assets.fromJson(v));
      });
    }
    if (json['brouchers'] != null) {
      brouchers = <Assets>[];
      json['brouchers'].forEach((v) {
        brouchers!.add(Assets.fromJson(v));
      });
    }
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(Products.fromJson(v));
      });
    }
    brandnameLanguage = json['brandname_language'];
    aboutLanguage = json['about_language'];
    eventMeetingRequestStatus = json['event_meeting_request_status'];
    allowMeetingRequest = json['allow_meeting_request'];
    maxMeetingRequestCount = json['max_meeting_request_count'];
    usedMeetingRequestCount = json['used_meeting_request_count'];
    balanceMeetingRequestCount = json['balance_meeting_request_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['about'] = about;
    data['account_type'] = accountType;
    data['address1'] = address1;
    data['address2'] = address2;
    data['address3'] = address3;
    data['city'] = city;
    data['state'] = state;
    data['pin'] = pin;
    data['country'] = country;
    data['land_line'] = landLine;
    data['mobile1'] = mobile1;
    data['mobile2'] = mobile2;
    data['email'] = email;
    data['website'] = website;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['designation'] = designation;
    data['occupation'] = occupation;
    data['occupation_other'] = occupationOther;
    data['gender'] = gender;
    data['avatar'] = avatar;
    data['registration_type'] = registrationType;
    data['created_on'] = createdOn;
    data['last_modified_on'] = lastModifiedOn;
    data['created_by_id'] = createdById;
    data['last_modified_by_id'] = lastModifiedById;
    data['user_id'] = userId;
    data['contact_first_name'] = contactFirstName;
    data['contact_last_name'] = contactLastName;
    data['interest_other'] = interestOther;
    data['is_email_verified'] = isEmailVerified;
    data['is_mobile_verified'] = isMobileVerified;
    data['location'] = location;
    data['sso_id'] = ssoId;
    data['image_bigthumb_url'] = imageBigthumbUrl;
    data['image_smallthumb_url'] = imageSmallthumbUrl;
    data['image_url'] = imageUrl;
    data['organisation_name'] = organisationName;
    data['email2'] = email2;
    data['visited_kisan'] = visitedKisan;
    data['source'] = source;
    data['has_paid'] = hasPaid;
    data['kisan_net_status'] = kisanNetStatus;
    data['gstin'] = gstin;
    data['last_active_datetime'] = lastActiveDatetime;
    data['tehsil'] = tehsil;
    data['last_sms_status'] = lastSmsStatus;
    data['whatsapp_status'] = whatsappStatus;
    data['tags'] = tags;
    data['is_dnd'] = isDnd;
    data['email_source'] = emailSource;
    data['mobile_source'] = mobileSource;
    data['last_login_app_type'] = lastLoginAppType;
    data['image_max_color'] = imageMaxColor;
    data['image_min_color'] = imageMinColor;
    data['country_code'] = countryCode;
    data['brandname_marathi'] = brandnameMarathi;
    data['brandname_hindi'] = brandnameHindi;
    data['about_marathi'] = aboutMarathi;
    data['about_hindi'] = aboutHindi;
    data['dealer_website'] = dealerWebsite;
    data['cover_media_id'] = coverMediaId;
    data['brandname'] = brandname;
    data['purpose'] = purpose;
    data['whatsapp_opt_in_status'] = whatsappOptInStatus;
    data['brandname_kannada'] = brandnameKannada;
    data['brandname_gujarati'] = brandnameGujarati;
    data['brandname_telugu'] = brandnameTelugu;
    data['brandname_tamil'] = brandnameTamil;
    data['brandname_punjabi'] = brandnamePunjabi;
    data['about_kannada'] = aboutKannada;
    data['about_gujarati'] = aboutGujarati;
    data['about_telugu'] = aboutTelugu;
    data['about_tamil'] = aboutTamil;
    data['about_punjabi'] = aboutPunjabi;
    data['brandname_bengali'] = brandnameBengali;
    data['brandname_malayalam'] = brandnameMalayalam;
    data['brandname_oriya'] = brandnameOriya;
    data['about_bengali'] = aboutBengali;
    data['about_malayalam'] = aboutMalayalam;
    data['about_oriya'] = aboutOriya;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['liked'] = liked;
    data['media_type'] = mediaType;
    data['zoom_meeting_id'] = zoomMeetingId;
    data['zoom_meeting_password'] = zoomMeetingPassword;
    data['zoom_meeting_allowed_audience'] = zoomMeetingAllowedAudience;
    data['is_meeting_started'] = isMeetingStarted;
    if (assets != null) {
      data['assets'] = assets!.map((v) => v.toJson()).toList();
    }
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    if (video != null) {
      data['video'] = video!.map((v) => v.toJson()).toList();
    }
    if (brouchers != null) {
      data['brouchers'] = brouchers!.map((v) => v.toJson()).toList();
    }
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    data['brandname_language'] = brandnameLanguage;
    data['about_language'] = aboutLanguage;
    data['event_meeting_request_status'] = eventMeetingRequestStatus;
    data['allow_meeting_request'] = allowMeetingRequest;
    data['max_meeting_request_count'] = maxMeetingRequestCount;
    data['used_meeting_request_count'] = usedMeetingRequestCount;
    data['balance_meeting_request_count'] = balanceMeetingRequestCount;
    return data;
  }
}

class Assets {
  String? id;
  int? uploadByUserid;
  String? updatedDatetime;
  String? forr;
  int? forItemId;
  String? forItemUuid;
  String? mediaType;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  bool? isCover;
  int? seqNo;
  String? title;
  bool? isDeleted;
  String? deletedDatetime;
  int? deletedByUserid;
  String? field1;
  String? field2;
  String? field3;
  String? field4;
  String? field5;
  String? originalMediaUrl;

  Assets({
    this.id,
    this.uploadByUserid,
    this.updatedDatetime,
    this.forr,
    this.forItemId,
    this.forItemUuid,
    this.mediaType,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.isCover,
    this.seqNo,
    this.title,
    this.isDeleted,
    this.deletedDatetime,
    this.deletedByUserid,
    this.field1,
    this.field2,
    this.field3,
    this.field4,
    this.field5,
    this.originalMediaUrl,
  });

  Assets.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uploadByUserid = json['upload_by_userid'];
    updatedDatetime = json['updated_datetime'];
    forr = json['for'];
    forItemId = json['for_item_id'];
    forItemUuid = json['for_item_uuid'];
    mediaType = json['media_type'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    isCover = json['is_cover'];
    seqNo = json['seq_no'];
    title = json['title'];
    isDeleted = json['is_deleted'];
    deletedDatetime = json['deleted_datetime'];
    deletedByUserid = json['deleted_by_userid'];
    field1 = json['field1'];
    field2 = json['field2'];
    field3 = json['field3'];
    field4 = json['field4'];
    field5 = json['field5'];
    originalMediaUrl = json['original_media_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['upload_by_userid'] = uploadByUserid;
    data['updated_datetime'] = updatedDatetime;
    data['for'] = forr;
    data['for_item_id'] = forItemId;
    data['for_item_uuid'] = forItemUuid;
    data['media_type'] = mediaType;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['is_cover'] = isCover;
    data['seq_no'] = seqNo;
    data['title'] = title;
    data['is_deleted'] = isDeleted;
    data['deleted_datetime'] = deletedDatetime;
    data['deleted_by_userid'] = deletedByUserid;
    data['field1'] = field1;
    data['field2'] = field2;
    data['field3'] = field3;
    data['field4'] = field4;
    data['field5'] = field5;
    data['original_media_url'] = originalMediaUrl;
    return data;
  }
}

class Products {
  int? id;
  int? userId;
  String? createdDatetime;
  String? titleEnglish;
  String? titleMarathi;
  String? titleHindi;
  String? descEnglish;
  String? descMarathi;
  String? descHindi;
  int? lastUpdatedUserId;
  String? lastUpdatedDatetime;
  String? approvedDatetime;
  int? approvedByUserId;
  String? rejectedDatetime;
  int? rejectedByUserId;
  double? price;
  String? currency;
  String? minUnit;
  String? status;
  bool? isDeleted;
  String? deletedDatetime;
  int? deletedByUserid;
  bool? featured;
  bool? isPublished;
  String? titleKannada;
  String? titleGujarati;
  String? titleTelugu;
  String? titleTamil;
  String? titlePunjabi;
  String? descKannada;
  String? descGujarati;
  String? descTelugu;
  String? descTamil;
  String? descPunjabi;
  String? titleBengali;
  String? titleMalayalam;
  String? titleOriya;
  String? descBengali;
  String? descMalayalam;
  String? descOriya;
  String? organisationName;
  String? brandname;
  String? brandnameMarathi;
  String? brandnameHindi;
  String? brandnameKannada;
  String? brandnameGujarati;
  String? brandnameTelugu;
  String? brandnameTamil;
  String? brandnamePunjabi;
  String? imageBigthumbUrl;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  String? mediaType;
  String? imageMaxColor;
  String? imageMinColor;
  int? topListing;
  String? titleLanguage;
  String? descriptionLanguage;
  String? brandnameLanguage;

  Products({
    this.id,
    this.userId,
    this.createdDatetime,
    this.titleEnglish,
    this.titleMarathi,
    this.titleHindi,
    this.descEnglish,
    this.descMarathi,
    this.descHindi,
    this.lastUpdatedUserId,
    this.lastUpdatedDatetime,
    this.approvedDatetime,
    this.approvedByUserId,
    this.rejectedDatetime,
    this.rejectedByUserId,
    this.price,
    this.currency,
    this.minUnit,
    this.status,
    this.isDeleted,
    this.deletedDatetime,
    this.deletedByUserid,
    this.featured,
    this.isPublished,
    this.titleKannada,
    this.titleGujarati,
    this.titleTelugu,
    this.titleTamil,
    this.titlePunjabi,
    this.descKannada,
    this.descGujarati,
    this.descTelugu,
    this.descTamil,
    this.descPunjabi,
    this.titleBengali,
    this.titleMalayalam,
    this.titleOriya,
    this.descBengali,
    this.descMalayalam,
    this.descOriya,
    this.organisationName,
    this.brandname,
    this.brandnameMarathi,
    this.brandnameHindi,
    this.brandnameKannada,
    this.brandnameGujarati,
    this.brandnameTelugu,
    this.brandnameTamil,
    this.brandnamePunjabi,
    this.imageBigthumbUrl,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.mediaType,
    this.imageMaxColor,
    this.imageMinColor,
    this.topListing,
    this.titleLanguage,
    this.descriptionLanguage,
    this.brandnameLanguage,
  });

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    createdDatetime = json['created_datetime'];
    titleEnglish = json['title_english'];
    titleMarathi = json['title_marathi'];
    titleHindi = json['title_hindi'];
    descEnglish = json['desc_english'];
    descMarathi = json['desc_marathi'];
    descHindi = json['desc_hindi'];
    lastUpdatedUserId = json['last_updated_user_id'];
    lastUpdatedDatetime = json['last_updated_datetime'];
    approvedDatetime = json['approved_datetime'];
    approvedByUserId = json['approved_by_user_id'];
    rejectedDatetime = json['rejected_datetime'];
    rejectedByUserId = json['rejected_by_user_id'];
    price = json['price'];
    currency = json['currency'];
    minUnit = json['min_unit'];
    status = json['status'];
    isDeleted = json['is_deleted'];
    deletedDatetime = json['deleted_datetime'];
    deletedByUserid = json['deleted_by_userid'];
    featured = json['featured'];
    isPublished = json['is_published'];
    titleKannada = json['title_kannada'];
    titleGujarati = json['title_gujarati'];
    titleTelugu = json['title_telugu'];
    titleTamil = json['title_tamil'];
    titlePunjabi = json['title_punjabi'];
    descKannada = json['desc_kannada'];
    descGujarati = json['desc_gujarati'];
    descTelugu = json['desc_telugu'];
    descTamil = json['desc_tamil'];
    descPunjabi = json['desc_punjabi'];
    titleBengali = json['title_bengali'];
    titleMalayalam = json['title_malayalam'];
    titleOriya = json['title_oriya'];
    descBengali = json['desc_bengali'];
    descMalayalam = json['desc_malayalam'];
    descOriya = json['desc_oriya'];
    organisationName = json['organisation_name'];
    brandname = json['brandname'];
    brandnameMarathi = json['brandname_marathi'];
    brandnameHindi = json['brandname_hindi'];
    brandnameKannada = json['brandname_kannada'];
    brandnameGujarati = json['brandname_gujarati'];
    brandnameTelugu = json['brandname_telugu'];
    brandnameTamil = json['brandname_tamil'];
    brandnamePunjabi = json['brandname_punjabi'];
    imageBigthumbUrl = json['image_bigthumb_url'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    mediaType = json['media_type'];
    imageMaxColor = json['image_max_color'];
    imageMinColor = json['image_min_color'];
    topListing = json['top_listing'];
    titleLanguage = json['title_language'];
    descriptionLanguage = json['description_language'];
    brandnameLanguage = json['brandname_language'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['created_datetime'] = createdDatetime;
    data['title_english'] = titleEnglish;
    data['title_marathi'] = titleMarathi;
    data['title_hindi'] = titleHindi;
    data['desc_english'] = descEnglish;
    data['desc_marathi'] = descMarathi;
    data['desc_hindi'] = descHindi;
    data['last_updated_user_id'] = lastUpdatedUserId;
    data['last_updated_datetime'] = lastUpdatedDatetime;
    data['approved_datetime'] = approvedDatetime;
    data['approved_by_user_id'] = approvedByUserId;
    data['rejected_datetime'] = rejectedDatetime;
    data['rejected_by_user_id'] = rejectedByUserId;
    data['price'] = price;
    data['currency'] = currency;
    data['min_unit'] = minUnit;
    data['status'] = status;
    data['is_deleted'] = isDeleted;
    data['deleted_datetime'] = deletedDatetime;
    data['deleted_by_userid'] = deletedByUserid;
    data['featured'] = featured;
    data['is_published'] = isPublished;
    data['title_kannada'] = titleKannada;
    data['title_gujarati'] = titleGujarati;
    data['title_telugu'] = titleTelugu;
    data['title_tamil'] = titleTamil;
    data['title_punjabi'] = titlePunjabi;
    data['desc_kannada'] = descKannada;
    data['desc_gujarati'] = descGujarati;
    data['desc_telugu'] = descTelugu;
    data['desc_tamil'] = descTamil;
    data['desc_punjabi'] = descPunjabi;
    data['title_bengali'] = titleBengali;
    data['title_malayalam'] = titleMalayalam;
    data['title_oriya'] = titleOriya;
    data['desc_bengali'] = descBengali;
    data['desc_malayalam'] = descMalayalam;
    data['desc_oriya'] = descOriya;
    data['organisation_name'] = organisationName;
    data['brandname'] = brandname;
    data['brandname_marathi'] = brandnameMarathi;
    data['brandname_hindi'] = brandnameHindi;
    data['brandname_kannada'] = brandnameKannada;
    data['brandname_gujarati'] = brandnameGujarati;
    data['brandname_telugu'] = brandnameTelugu;
    data['brandname_tamil'] = brandnameTamil;
    data['brandname_punjabi'] = brandnamePunjabi;
    data['image_bigthumb_url'] = imageBigthumbUrl;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['media_type'] = mediaType;
    data['image_max_color'] = imageMaxColor;
    data['image_min_color'] = imageMinColor;
    data['top_listing'] = topListing;
    data['title_language'] = titleLanguage;
    data['description_language'] = descriptionLanguage;
    data['brandname_language'] = brandnameLanguage;
    return data;
  }
}
