class Profile {
  String? email;
  String? username;
  String? firstName;
  String? lastName;
  String? lastLogin;
  UserProfile? userProfile;

  Profile({
    this.email,
    this.username,
    this.firstName,
    this.lastName,
    this.lastLogin,
    this.userProfile,
  });

  Profile.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    username = json['username'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    lastLogin = json['last_login'];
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
    data['last_login'] = lastLogin;
    if (userProfile != null) {
      data['user_profile'] = userProfile!.toJson();
    }
    return data;
  }

  Profile copyWith({
    String? email,
    String? username,
    String? firstName,
    String? lastName,
    String? lastLogin,
    UserProfile? userProfile,
  }) {
    return Profile(
      email: email ?? this.email,
      username: username ?? this.username,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      lastLogin: lastLogin ?? this.lastLogin,
      userProfile: userProfile ?? this.userProfile,
    );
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
  String? imageUrl;
  String? imageBigthumbUrl;
  String? imageSmallthumbUrl;
  String? registrationType;
  String? createdOn;
  String? lastModifiedOn;
  String? contactFirstName;
  String? contactLastName;
  String? location;
  String? interestOther;
  bool? isEmailVerified;
  bool? isMobileVerified;
  String? ssoId;
  String? gstin;
  String? lastActiveDatetime;
  String? tehsil;
  String? lastSmsStatus;
  bool? whatsappStatus;
  bool? isDnd;
  String? emailSource;
  String? mobileSource;
  String? lastLoginAppType;
  String? countryCode;
  bool? whatsappOptInStatus;
  bool? isActiveOnKisanApp;
  int? user;
  int? createdBy;
  int? lastModifiedBy;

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
    this.isDnd,
    this.emailSource,
    this.mobileSource,
    this.lastLoginAppType,
    this.countryCode,
    this.whatsappOptInStatus,
    this.isActiveOnKisanApp,
    this.user,
    this.createdBy,
    this.lastModifiedBy,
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
    isDnd = json['is_dnd'];
    emailSource = json['email_source'];
    mobileSource = json['mobile_source'];
    lastLoginAppType = json['last_login_app_type'];
    countryCode = json['country_code'];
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
    data['is_dnd'] = isDnd;
    data['email_source'] = emailSource;
    data['mobile_source'] = mobileSource;
    data['last_login_app_type'] = lastLoginAppType;
    data['country_code'] = countryCode;
    data['whatsapp_opt_in_status'] = whatsappOptInStatus;
    data['is_active_on_kisan_app'] = isActiveOnKisanApp;
    data['user'] = user;
    data['created_by'] = createdBy;
    data['last_modified_by'] = lastModifiedBy;

    return data;
  }

  UserProfile copyWith({
    String? id,
    String? about,
    int? accountType,
    String? address1,
    String? address2,
    String? address3,
    String? city,
    String? state,
    String? pin,
    String? country,
    String? landLine,
    String? mobile1,
    String? mobile2,
    String? email,
    String? email2,
    String? website,
    bool? hasPaid,
    bool? visitedKisan,
    bool? kisanNetStatus,
    String? source,
    String? longitude,
    String? latitude,
    String? designation,
    String? occupation,
    String? occupationOther,
    String? gender,
    String? avatar,
    String? organisationName,
    String? imageUrl,
    String? imageBigthumbUrl,
    String? imageSmallthumbUrl,
    String? registrationType,
    String? createdOn,
    String? lastModifiedOn,
    String? contactFirstName,
    String? contactLastName,
    String? location,
    String? interestOther,
    bool? isEmailVerified,
    bool? isMobileVerified,
    String? ssoId,
    String? gstin,
    String? lastActiveDatetime,
    String? tehsil,
    String? lastSmsStatus,
    bool? whatsappStatus,
    bool? isDnd,
    String? emailSource,
    String? mobileSource,
    String? lastLoginAppType,
    String? countryCode,
    bool? whatsappOptInStatus,
    bool? isActiveOnKisanApp,
    int? user,
    int? createdBy,
    int? lastModifiedBy,
  }) {
    return UserProfile(
      id: id ?? this.id,
      about: about ?? this.about,
      accountType: accountType ?? this.accountType,
      address1: address1 ?? this.address1,
      address2: address2 ?? this.address2,
      address3: address3 ?? this.address3,
      city: city ?? this.city,
      state: state ?? this.state,
      pin: pin ?? this.pin,
      country: country ?? this.country,
      landLine: landLine ?? this.landLine,
      mobile1: mobile1 ?? this.mobile1,
      mobile2: mobile2 ?? this.mobile2,
      email: email ?? this.email,
      email2: email2 ?? this.email2,
      website: website ?? this.website,
      hasPaid: hasPaid ?? this.hasPaid,
      visitedKisan: visitedKisan ?? this.visitedKisan,
      kisanNetStatus: kisanNetStatus ?? this.kisanNetStatus,
      source: source ?? this.source,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      designation: designation ?? this.designation,
      occupation: occupation ?? this.occupation,
      occupationOther: occupationOther ?? this.occupationOther,
      gender: gender ?? this.gender,
      avatar: avatar ?? this.avatar,
      organisationName: organisationName ?? this.organisationName,
      imageUrl: imageUrl ?? this.imageUrl,
      imageBigthumbUrl: imageBigthumbUrl ?? this.imageBigthumbUrl,
      imageSmallthumbUrl: imageSmallthumbUrl ?? this.imageSmallthumbUrl,
      registrationType: registrationType ?? this.registrationType,
      createdOn: createdOn ?? this.createdOn,
      lastModifiedOn: lastModifiedOn ?? this.lastModifiedOn,
      contactFirstName: contactFirstName ?? this.contactFirstName,
      contactLastName: contactLastName ?? this.contactLastName,
      location: location ?? this.location,
      interestOther: interestOther ?? this.interestOther,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isMobileVerified: isMobileVerified ?? this.isMobileVerified,
      ssoId: ssoId ?? this.ssoId,
      gstin: gstin ?? this.gstin,
      lastActiveDatetime: lastActiveDatetime ?? this.lastActiveDatetime,
      tehsil: tehsil ?? this.tehsil,
      lastSmsStatus: lastSmsStatus ?? this.lastSmsStatus,
      whatsappStatus: whatsappStatus ?? this.whatsappStatus,
      isDnd: isDnd ?? this.isDnd,
      emailSource: emailSource ?? this.emailSource,
      mobileSource: mobileSource ?? this.mobileSource,
      lastLoginAppType: lastLoginAppType ?? this.lastLoginAppType,
      countryCode: countryCode ?? this.countryCode,
      whatsappOptInStatus: whatsappOptInStatus ?? this.whatsappOptInStatus,
      isActiveOnKisanApp: isActiveOnKisanApp ?? this.isActiveOnKisanApp,
      user: user ?? this.user,
      createdBy: createdBy ?? this.createdBy,
      lastModifiedBy: lastModifiedBy ?? this.lastModifiedBy,
    );
  }
}
