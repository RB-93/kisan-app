import 'package:equatable/equatable.dart';

class UserActivity {
  String? id;
  String? firstName;
  String? lastName;
  String? eventcode;
  int? activityByUserid;
  int? activityForUserid;
  String? activityForUserType;
  String? activityCode;
  String? source;
  String? field1;
  String? activityByUserType;
  int? activityForItemId;
  String? uid;
  String? activityDatetimeUtc;
  String? activityDatetime;
  UserData? userData;
  Products? products;
  Company? company;

  UserActivity({
    this.id,
    this.firstName,
    this.lastName,
    this.eventcode,
    this.activityByUserid,
    this.activityForUserid,
    this.activityForUserType,
    this.activityCode,
    this.source,
    this.field1,
    this.activityByUserType,
    this.activityForItemId,
    this.uid,
    this.activityDatetimeUtc,
    this.activityDatetime,
    this.userData,
    this.products,
    this.company,
  });

  UserActivity.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    eventcode = json['eventcode'];
    activityByUserid = json['activity_by_userid'];
    activityForUserid = json['activity_for_userid'];
    activityForUserType = json['activity_for_user_type'];
    activityCode = json['activity_code'];
    source = json['source'];
    field1 = json['field1'];
    activityByUserType = json['activity_by_user_type'];
    activityForItemId = json['activity_for_item_id'];
    uid = json['uid'];
    activityDatetimeUtc = json['activity_datetime_utc'];
    activityDatetime = json['activity_datetime'];
    userData =
        json['user_data'] != null ? UserData.fromJson(json['user_data']) : null;
    products =
        json['products'] != null ? Products.fromJson(json['products']) : null;
    company =
        json['company'] != null ? Company.fromJson(json['company']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['eventcode'] = eventcode;
    data['activity_by_userid'] = activityByUserid;
    data['activity_for_userid'] = activityForUserid;
    data['activity_for_user_type'] = activityForUserType;
    data['activity_code'] = activityCode;
    data['source'] = source;
    data['field1'] = field1;
    data['activity_by_user_type'] = activityByUserType;
    data['activity_for_item_id'] = activityForItemId;
    data['uid'] = uid;
    data['activity_datetime_utc'] = activityDatetimeUtc;
    data['activity_datetime'] = activityDatetime;
    if (userData != null) {
      data['user_data'] = userData!.toJson();
    }
    if (products != null) {
      data['products'] = products!.toJson();
    }
    if (company != null) {
      data['company'] = company!.toJson();
    }
    return data;
  }
}

class UserData {
  int? userId;
  String? imageBigthumbUrl;
  String? mobile;
  String? city;
  String? state;
  String? country;
  String? firstName;
  String? lastName;
  String? organisationName;

  UserData({
    this.userId,
    this.imageBigthumbUrl,
    this.mobile,
    this.city,
    this.state,
    this.country,
    this.firstName,
    this.lastName,
    this.organisationName,
  });

  UserData.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    imageBigthumbUrl = json['image_bigthumb_url'];
    mobile = json['mobile'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    organisationName = json['organisation_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['image_bigthumb_url'] = imageBigthumbUrl;
    data['mobile'] = mobile;
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['organisation_name'] = organisationName;
    return data;
  }
}

class Products {
  int? id;
  int? userId;
  String? createdDatetime;
  String? titleEnglish;
  String? descEnglish;
  int? lastUpdatedUserId;
  String? lastUpdatedDatetime;
  String? approvedDatetime;
  int? approvedByUserId;
  String? currency;
  String? status;
  bool? isDeleted;
  bool? featured;
  bool? isPublished;
  String? organisationName;
  String? imageBigthumbUrl;
  String? mediaType;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;

  Products({
    this.id,
    this.userId,
    this.createdDatetime,
    this.titleEnglish,
    this.descEnglish,
    this.lastUpdatedUserId,
    this.lastUpdatedDatetime,
    this.approvedDatetime,
    this.approvedByUserId,
    this.currency,
    this.status,
    this.isDeleted,
    this.featured,
    this.isPublished,
    this.organisationName,
    this.imageBigthumbUrl,
    this.mediaType,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
  });

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    createdDatetime = json['created_datetime'];
    titleEnglish = json['title_english'];
    descEnglish = json['desc_english'];
    lastUpdatedUserId = json['last_updated_user_id'];
    lastUpdatedDatetime = json['last_updated_datetime'];
    approvedDatetime = json['approved_datetime'];
    approvedByUserId = json['approved_by_user_id'];
    currency = json['currency'];
    status = json['status'];
    isDeleted = json['is_deleted'];
    featured = json['featured'];
    isPublished = json['is_published'];
    organisationName = json['organisation_name'];
    imageBigthumbUrl = json['image_bigthumb_url'];
    mediaType = json['media_type'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['created_datetime'] = createdDatetime;
    data['title_english'] = titleEnglish;
    data['desc_english'] = descEnglish;
    data['last_updated_user_id'] = lastUpdatedUserId;
    data['last_updated_datetime'] = lastUpdatedDatetime;
    data['approved_datetime'] = approvedDatetime;
    data['approved_by_user_id'] = approvedByUserId;
    data['currency'] = currency;
    data['status'] = status;
    data['is_deleted'] = isDeleted;
    data['featured'] = featured;
    data['is_published'] = isPublished;
    data['organisation_name'] = organisationName;
    data['image_bigthumb_url'] = imageBigthumbUrl;
    data['media_type'] = mediaType;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    return data;
  }
}

class Company {
  int? userId;
  String? imageBigthumbUrl;
  String? mobile;
  String? city;
  String? state;
  String? country;
  String? firstName;
  String? lastName;
  int? eventRegisterTypeId;
  String? organisationName;

  Company({
    this.userId,
    this.imageBigthumbUrl,
    this.mobile,
    this.city,
    this.state,
    this.country,
    this.firstName,
    this.lastName,
    this.eventRegisterTypeId,
    this.organisationName,
  });

  Company.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    imageBigthumbUrl = json['image_bigthumb_url'];
    mobile = json['mobile'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    eventRegisterTypeId = json['event_register_type_id'];
    organisationName = json['organisation_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['image_bigthumb_url'] = imageBigthumbUrl;
    data['mobile'] = mobile;
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['event_register_type_id'] = eventRegisterTypeId;
    data['organisation_name'] = organisationName;
    return data;
  }
}

class ActivityViewModel extends Equatable {
  final String? imageUrl;

  final String userName;

  final String? miniImage;

  final String? companyName;

  final String timeText;

  final int companyId;

  final bool enableCall;

  final bool enableWhatsApp;

  final int? productId;
  final String? productName;

  final ActivityType activityType;

  final String mobile;

  final ActivityLocation activityLocation;
  const ActivityViewModel({
    required this.imageUrl,
    required this.userName,
    required this.companyName,
    required this.timeText,
    required this.companyId,
    required this.enableCall,
    required this.enableWhatsApp,
    required this.productId,
    required this.productName,
    required this.activityType,
    required this.activityLocation,
    required this.miniImage,
    required this.mobile,
  });

  @override
  List<Object?> get props => [
        imageUrl,
        miniImage,
        userName,
        companyId,
        timeText,
        companyName,
        enableCall,
        enableWhatsApp,
        productId,
        productName,
        activityType,
        activityLocation,
        mobile,
      ];
}

enum ActivityType {
  call,
  whatsapp,
  callbackRequest,
}

enum ActivityLocation {
  product,
  company,
}
