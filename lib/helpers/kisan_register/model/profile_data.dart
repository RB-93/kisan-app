class ProfileData {
  ProfileData({
    required this.email,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.lastLogin,
    required this.userProfile,
  });
  late final String? email;
  late final String? username;
  late final String firstName;
  late final String lastName;
  late final String lastLogin;
  late final UserProfile userProfile;

  ProfileData.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    username = json['username'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    lastLogin = json['last_login'];
    userProfile = UserProfile.fromJson(json['user_profile']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['email'] = email;
    data['username'] = username;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['last_login'] = lastLogin;
    data['user_profile'] = userProfile.toJson();
    return data;
  }
}

class UserProfile {
  UserProfile({
    required this.id,
    required this.about,
    required this.accountType,
    required this.address1,
    required this.address2,
    required this.address3,
    required this.city,
    required this.state,
    required this.pin,
    required this.country,
    required this.landLine,
    required this.mobile1,
    required this.mobile2,
    required this.email,
    required this.email2,
    required this.website,
    required this.hasPaid,
    required this.visitedKisan,
    required this.kisanNetStatus,
    required this.source,
    required this.longitude,
    required this.latitude,
    required this.designation,
    required this.occupation,
    required this.occupationOther,
    required this.gender,
    required this.avatar,
    required this.organisationName,
    required this.productImages,
    required this.imageUrl,
    required this.imageBigthumbUrl,
    required this.imageSmallthumbUrl,
    required this.registrationType,
    required this.createdOn,
    required this.lastModifiedOn,
    required this.contactFirstName,
    required this.contactLastName,
    required this.location,
    required this.interestOther,
    required this.isEmailVerified,
    required this.isMobileVerified,
    required this.ssoId,
    required this.gstin,
    required this.lastActiveDatetime,
    required this.tehsil,
    required this.lastSmsStatus,
    required this.whatsappStatus,
    required this.tags,
    required this.isDnd,
    required this.emailSource,
    required this.mobileSource,
    required this.lastLoginAppType,
    required this.imageMaxColor,
    required this.imageMinColor,
    required this.countryCode,
    required this.brandnameMarathi,
    required this.brandnameHindi,
    required this.brandnameKannada,
    required this.brandnameGujarati,
    required this.brandnameTelugu,
    required this.brandnameTamil,
    required this.brandnamePunjabi,
    required this.brandnameBengali,
    required this.brandnameMalayalam,
    required this.brandnameOriya,
    required this.aboutMarathi,
    required this.aboutHindi,
    required this.aboutKannada,
    required this.aboutGujarati,
    required this.aboutTelugu,
    required this.aboutTamil,
    required this.aboutPunjabi,
    required this.aboutBengali,
    required this.aboutMalayalam,
    required this.aboutOriya,
    required this.dealerWebsite,
    required this.coverMediaId,
    required this.brandname,
    required this.purpose,
    required this.whatsappOptInStatus,
    required this.isActiveOnKisanApp,
    required this.language,
    required this.user,
    required this.createdBy,
    required this.lastModifiedBy,
    required this.interests,
    required this.interestsSubcategories,
  });

  late final String? id;
  late final String? about;
  late final int? accountType;
  late final String? address1;
  late final String? address2;
  late final String? address3;
  late final String? city;
  late final String? state;
  late final String? pin;
  late final String? country;
  late final String? landLine;
  late final String? mobile1;
  late final String? mobile2;
  late final String? email;
  late final String? email2;
  late final String? website;
  late final bool? hasPaid;
  late final bool? visitedKisan;
  late final bool? kisanNetStatus;
  late final String? source;
  late final String? longitude;
  late final String? latitude;
  late final String? designation;
  late final String? occupation;
  late final String? occupationOther;
  late final String? gender;
  late final String? avatar;
  late final String? organisationName;
  late final dynamic productImages;
  late final String? imageUrl;
  late final String? imageBigthumbUrl;
  late final String? imageSmallthumbUrl;
  late final String? registrationType;
  late final String? createdOn;
  late final String? lastModifiedOn;
  late final String? contactFirstName;
  late final String? contactLastName;
  late final String? location;
  late final String? interestOther;
  late final bool? isEmailVerified;
  late final bool? isMobileVerified;
  late final String? ssoId;
  late final String? gstin;
  late final String? lastActiveDatetime;
  late final String? tehsil;
  late final String? lastSmsStatus;
  late final bool? whatsappStatus;
  late final String? tags;
  late final bool? isDnd;
  late final String? emailSource;
  late final String? mobileSource;
  late final String? lastLoginAppType;
  late final String? imageMaxColor;
  late final String? imageMinColor;
  late final String? countryCode;
  late final String? brandnameMarathi;
  late final String? brandnameHindi;
  late final String? brandnameKannada;
  late final String? brandnameGujarati;
  late final String? brandnameTelugu;
  late final String? brandnameTamil;
  late final String? brandnamePunjabi;
  late final String? brandnameBengali;
  late final String? brandnameMalayalam;
  late final String? brandnameOriya;
  late final String? aboutMarathi;
  late final String? aboutHindi;
  late final String? aboutKannada;
  late final String? aboutGujarati;
  late final String? aboutTelugu;
  late final String? aboutTamil;
  late final String? aboutPunjabi;
  late final String? aboutBengali;
  late final String? aboutMalayalam;
  late final String? aboutOriya;
  late final String? dealerWebsite;
  late final String? coverMediaId;
  late final String? brandname;
  late final String? purpose;
  late final bool? whatsappOptInStatus;
  late final bool? isActiveOnKisanApp;
  late final String? language;
  late final int? user;
  late final int? createdBy;
  late final int? lastModifiedBy;
  late final List<dynamic>? interests;
  late final List<dynamic>? interestsSubcategories;

  UserProfile.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    about = json['about'];
    accountType = json['account_type'];
    address1 = json['address1'] ?? '';
    address2 = json['address2'] ?? '';
    address3 = json['address3'] ?? '';
    city = json['city'];
    state = json['state'];
    pin = json['pin'];
    country = json['country'];
    landLine = json['land_line'] ?? '';
    mobile1 = json['mobile1'];
    mobile2 = json['mobile2'];
    email = json['email'];
    email2 = json['email2'] ?? '';
    website = json['website'];
    hasPaid = json['has_paid'];
    visitedKisan = json['visited_kisan'];
    kisanNetStatus = json['kisan_net_status'];
    source = json['source'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    designation = json['designation'] ?? '';
    occupation = json['occupation'] ?? '';
    occupationOther = json['occupation_other'] ?? '';
    gender = json['gender'] ?? '';
    avatar = json['avatar'] ?? '';
    organisationName = json['organisation_name'] ?? '';
    // productImages =
    //     List.castFrom<dynamic, dynamic>(json['product_images'] ?? []);
    imageUrl = json['image_url'];
    imageBigthumbUrl = json['image_bigthumb_url'];
    imageSmallthumbUrl = json['image_smallthumb_url'];
    registrationType = json['registration_type'];
    createdOn = json['created_on'];
    lastModifiedOn = json['last_modified_on'];
    contactFirstName = json['contact_first_name'];
    contactLastName = json['contact_last_name'];
    location = json['location'];
    interestOther = json['interest_other'];
    isEmailVerified = json['is_email_verified'];
    isMobileVerified = json['is_mobile_verified'];
    ssoId = json['sso_id'];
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
    countryCode = json['country_code'] ?? '+91';
    brandnameMarathi = json['brandname_marathi'];
    brandnameHindi = json['brandname_hindi'];
    brandnameKannada = json['brandname_kannada'];
    brandnameGujarati = json['brandname_gujarati'];
    brandnameTelugu = json['brandname_telugu'];
    brandnameTamil = json['brandname_tamil'];
    brandnamePunjabi = json['brandname_punjabi'];
    brandnameBengali = json['brandname_bengali'];
    brandnameMalayalam = json['brandname_malayalam'];
    brandnameOriya = json['brandname_oriya'];
    aboutMarathi = json['about_marathi'];
    aboutHindi = json['about_hindi'];
    aboutKannada = json['about_kannada'];
    aboutGujarati = json['about_gujarati'];
    aboutTelugu = json['about_telugu'];
    aboutTamil = json['about_tamil'];
    aboutPunjabi = json['about_punjabi'];
    aboutBengali = json['about_bengali'];
    aboutMalayalam = json['about_malayalam'];
    aboutOriya = json['about_oriya'];
    dealerWebsite = json['dealer_website'];
    coverMediaId = json['cover_media_id'];
    brandname = json['brandname'];
    purpose = json['purpose'];
    whatsappOptInStatus = json['whatsapp_opt_in_status'];
    isActiveOnKisanApp = json['is_active_on_kisan_app'];
    language = json['language'];
    user = json['user'];
    createdBy = json['created_by'];
    lastModifiedBy = json['last_modified_by'];
    // interests = List.castFrom<dynamic, dynamic>(json['interests']);
    // interestsSubcategories =
    //     List.castFrom<dynamic, dynamic>(json['interests_subcategories']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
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
    data['email2'] = email2;
    data['website'] = website;
    data['has_paid'] = hasPaid;
    data['visited_kisan'] = visitedKisan;
    data['kisan_net_status'] = kisanNetStatus;
    data['source'] = source;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['designation'] = designation;
    data['occupation'] = occupation;
    data['occupation_other'] = occupationOther;
    data['gender'] = gender;
    data['avatar'] = avatar;
    data['organisation_name'] = organisationName;
    data['product_images'] = productImages;
    data['image_url'] = imageUrl;
    data['image_bigthumb_url'] = imageBigthumbUrl;
    data['image_smallthumb_url'] = imageSmallthumbUrl;
    data['registration_type'] = registrationType;
    data['created_on'] = createdOn;
    data['last_modified_on'] = lastModifiedOn;
    data['contact_first_name'] = contactFirstName;
    data['contact_last_name'] = contactLastName;
    data['location'] = location;
    data['interest_other'] = interestOther;
    data['is_email_verified'] = isEmailVerified;
    data['is_mobile_verified'] = isMobileVerified;
    data['sso_id'] = ssoId;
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
    data['brandname_kannada'] = brandnameKannada;
    data['brandname_gujarati'] = brandnameGujarati;
    data['brandname_telugu'] = brandnameTelugu;
    data['brandname_tamil'] = brandnameTamil;
    data['brandname_punjabi'] = brandnamePunjabi;
    data['brandname_bengali'] = brandnameBengali;
    data['brandname_malayalam'] = brandnameMalayalam;
    data['brandname_oriya'] = brandnameOriya;
    data['about_marathi'] = aboutMarathi;
    data['about_hindi'] = aboutHindi;
    data['about_kannada'] = aboutKannada;
    data['about_gujarati'] = aboutGujarati;
    data['about_telugu'] = aboutTelugu;
    data['about_tamil'] = aboutTamil;
    data['about_punjabi'] = aboutPunjabi;
    data['about_bengali'] = aboutBengali;
    data['about_malayalam'] = aboutMalayalam;
    data['about_oriya'] = aboutOriya;
    data['dealer_website'] = dealerWebsite;
    data['cover_media_id'] = coverMediaId;
    data['brandname'] = brandname;
    data['purpose'] = purpose;
    data['whatsapp_opt_in_status'] = whatsappOptInStatus;
    data['is_active_on_kisan_app'] = isActiveOnKisanApp;
    data['language'] = language;
    data['user'] = user;
    data['created_by'] = createdBy;
    data['last_modified_by'] = lastModifiedBy;
    data['interests'] = interests;
    data['interests_subcategories'] = interestsSubcategories;
    return data;
  }
}
