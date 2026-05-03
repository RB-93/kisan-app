class LoginUserData {
  String? email;
  String? username;
  String? firstName;
  String? lastName;
  UserProfile? userProfile;

  LoginUserData({
    this.email,
    this.username,
    this.firstName,
    this.lastName,
    this.userProfile,
  });

  LoginUserData.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    username = json['username'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    userProfile = json['user_profile'] != null
        ? UserProfile.fromJson(json['user_profile'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['username'] = username;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    if (userProfile != null) {
      data['user_profile'] = userProfile!.toJson();
    }
    return data;
  }
}

class UserProfile {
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
  String? email2;
  String? website;
  bool? hasPaid;
  bool? visitedKisan;
  bool? kisanNetStatus;
  String? source;
  String? longitude;
  String? latitude;
  String? designation;
  String? occupation;
  String? occupationOther;
  String? gender;
  String? avatar;
  String? organisationName;
  dynamic productImages;
  String? imageUrl;
  String? imageBigthumbUrl;
  String? imageSmallthumbUrl;
  String? registrationType;
  String? createdOn;
  String? lastModifiedOn;
  String? contactFirstName;
  String? contactLastName;
  dynamic location;
  String? interestOther;
  bool? isEmailVerified;
  bool? isMobileVerified;
  String? ssoId;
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
  String? brandnameKannada;
  String? brandnameGujarati;
  String? brandnameTelugu;
  String? brandnameTamil;
  String? brandnamePunjabi;
  String? brandnameBengali;
  String? brandnameMalayalam;
  String? brandnameOriya;
  String? aboutMarathi;
  String? aboutHindi;
  String? aboutKannada;
  String? aboutGujarati;
  String? aboutTelugu;
  String? aboutTamil;
  String? aboutPunjabi;
  String? aboutBengali;
  String? aboutMalayalam;
  String? aboutOriya;
  String? dealerWebsite;
  String? coverMediaId;
  String? brandname;
  String? purpose;
  bool? whatsappOptInStatus;
  bool? isActiveOnKisanApp;
  int? user;
  int? createdBy;
  int? lastModifiedBy;
  List<dynamic>? interests;
  List<dynamic>? interestsSubcategories;

  UserProfile({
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
    this.email2,
    this.website,
    this.hasPaid,
    this.visitedKisan,
    this.kisanNetStatus,
    this.source,
    this.longitude,
    this.latitude,
    this.designation,
    this.occupation,
    this.occupationOther,
    this.gender,
    this.avatar,
    this.organisationName,
    this.productImages,
    this.imageUrl,
    this.imageBigthumbUrl,
    this.imageSmallthumbUrl,
    this.registrationType,
    this.createdOn,
    this.lastModifiedOn,
    this.contactFirstName,
    this.contactLastName,
    this.location,
    this.interestOther,
    this.isEmailVerified,
    this.isMobileVerified,
    this.ssoId,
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
    this.brandnameKannada,
    this.brandnameGujarati,
    this.brandnameTelugu,
    this.brandnameTamil,
    this.brandnamePunjabi,
    this.brandnameBengali,
    this.brandnameMalayalam,
    this.brandnameOriya,
    this.aboutMarathi,
    this.aboutHindi,
    this.aboutKannada,
    this.aboutGujarati,
    this.aboutTelugu,
    this.aboutTamil,
    this.aboutPunjabi,
    this.aboutBengali,
    this.aboutMalayalam,
    this.aboutOriya,
    this.dealerWebsite,
    this.coverMediaId,
    this.brandname,
    this.purpose,
    this.whatsappOptInStatus,
    this.isActiveOnKisanApp,
    this.user,
    this.createdBy,
    this.lastModifiedBy,
    this.interests,
    this.interestsSubcategories,
  });

  UserProfile.fromJson(Map<String, dynamic> json) {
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
    email2 = json['email2'];
    website = json['website'];
    hasPaid = json['has_paid'];
    visitedKisan = json['visited_kisan'];
    kisanNetStatus = json['kisan_net_status'];
    source = json['source'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    designation = json['designation'];
    occupation = json['occupation'];
    occupationOther = json['occupation_other'];
    gender = json['gender'];
    avatar = json['avatar'];
    organisationName = json['organisation_name'];
    productImages = json['product_images'];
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
    countryCode = json['country_code'];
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
    user = json['user'];
    createdBy = json['created_by'];
    lastModifiedBy = json['last_modified_by'];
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
    data['user'] = user;
    data['created_by'] = createdBy;
    data['last_modified_by'] = lastModifiedBy;
    return data;
  }
}
