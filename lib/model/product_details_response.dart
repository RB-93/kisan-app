import 'package:kisan_lite/constants.dart';

class ProductDetailsResponse {
  String? responseCode;
  String? message;
  String? success;
  ProductDetails? data;
  int? count;
  int? timeInMillis;

  ProductDetailsResponse({
    this.responseCode,
    this.message,
    this.success,
    this.data,
    this.count,
    this.timeInMillis,
  });

  ProductDetailsResponse.fromJson(Map<String, dynamic> json) {
    responseCode = json['response_code'];
    message = json['message'];
    success = json['success'];
    data = json['data'] != null ? ProductDetails.fromJson(json['data']) : null;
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

class ProductDetails {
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
  String? brandnameHindi;
  String? brandnameMarathi;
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
  bool? liked;
  String? imageMaxColor;
  String? imageMinColor;
  int? productCategoryId;
  String? zoomMeetingId;
  String? zoomMeetingPassword;
  String? zoomMeetingAllowedAudience;
  bool? isMeetingStarted;
  List<Assets>? assets;
  List<Assets>? images;
  List<Assets>? video;
  List<Assets>? brouchers;
  List<Offers>? offers;
  String? titleLanguage;
  String? descriptionLanguage;
  String? brandnameLanguage;

  ProductDetails({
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
    this.brandnameHindi,
    this.brandnameMarathi,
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
    this.liked,
    this.imageMaxColor,
    this.imageMinColor,
    this.productCategoryId,
    this.zoomMeetingId,
    this.zoomMeetingPassword,
    this.zoomMeetingAllowedAudience,
    this.isMeetingStarted,
    this.assets,
    this.images,
    this.video,
    this.brouchers,
    this.offers,
    this.titleLanguage,
    this.descriptionLanguage,
    this.brandnameLanguage,
  });

  ProductDetails.fromJson(Map<String, dynamic> json) {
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
    brandnameHindi = json['brandname_hindi'];
    brandnameMarathi = json['brandname_marathi'];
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
    liked = json['liked'];
    imageMaxColor = json['image_max_color'] ?? green;
    imageMinColor = json['image_min_color'];
    productCategoryId = json['product_category_id'];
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
    if (json['offers'] != null) {
      offers = <Offers>[];
      json['offers'].forEach((v) {
        offers!.add(Offers.fromJson(v));
      });
    }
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
    data['brandname_hindi'] = brandnameHindi;
    data['brandname_marathi'] = brandnameMarathi;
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
    data['liked'] = liked;
    data['image_max_color'] = imageMaxColor;
    data['image_min_color'] = imageMinColor;
    data['product_category_id'] = productCategoryId;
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
    if (offers != null) {
      data['offers'] = offers!.map((v) => v.toJson()).toList();
    }
    data['title_language'] = titleLanguage;
    data['description_language'] = descriptionLanguage;
    data['brandname_language'] = brandnameLanguage;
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

class Offers {
  int? offerId;
  double? random;
  int? id;
  int? userId;
  String? mediaId;
  String? forr;
  int? forItemId;
  String? forItemUuid;
  String? title;
  String? description;
  int? offerType;
  double? amount;
  String? freeItem;
  String? percentageDiscount;
  String? currency;
  String? disclaimer;
  String? validDate;
  String? createdDate;
  String? updatedDate;
  String? validStartDate;
  String? titleMarathi;
  String? titleHindi;
  String? descMarathi;
  String? descHindi;
  bool? isDeleted;
  String? deletedDatetime;
  int? deletedByUserid;
  String? status;
  bool? offerPublishStatus;
  String? createdDatetime;
  String? titleEnglish;
  String? descEnglish;
  int? lastUpdatedUserId;
  String? lastUpdatedDatetime;
  String? approvedDatetime;
  int? approvedByUserId;
  String? rejectedDatetime;
  int? rejectedByUserId;
  double? price;
  String? minUnit;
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
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  String? mediaType;
  bool? requested;
  String? orgImage;
  String? imageMaxColor;
  String? imageMinColor;

  Offers({
    this.offerId,
    this.random,
    this.id,
    this.userId,
    this.mediaId,
    this.forr,
    this.forItemId,
    this.forItemUuid,
    this.title,
    this.description,
    this.offerType,
    this.amount,
    this.freeItem,
    this.percentageDiscount,
    this.currency,
    this.disclaimer,
    this.validDate,
    this.createdDate,
    this.updatedDate,
    this.validStartDate,
    this.titleMarathi,
    this.titleHindi,
    this.descMarathi,
    this.descHindi,
    this.isDeleted,
    this.deletedDatetime,
    this.deletedByUserid,
    this.status,
    this.offerPublishStatus,
    this.createdDatetime,
    this.titleEnglish,
    this.descEnglish,
    this.lastUpdatedUserId,
    this.lastUpdatedDatetime,
    this.approvedDatetime,
    this.approvedByUserId,
    this.rejectedDatetime,
    this.rejectedByUserId,
    this.price,
    this.minUnit,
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
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.mediaType,
    this.requested,
    this.orgImage,
    this.imageMaxColor,
    this.imageMinColor,
  });

  Offers.fromJson(Map<String, dynamic> json) {
    offerId = json['offer_id'];
    random = json['random'];
    id = json['id'];
    userId = json['user_id'];
    mediaId = json['media_id'];
    forr = json['for'];
    forItemId = json['for_item_id'];
    forItemUuid = json['for_item_uuid'];
    title = json['title'];
    description = json['description'];
    offerType = json['offer_type'];
    amount = json['amount'];
    freeItem = json['free_item'];
    percentageDiscount = json['percentage_discount'];
    currency = json['currency'];
    disclaimer = json['disclaimer'];
    validDate = json['valid_date'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    validStartDate = json['valid_start_date'];
    titleMarathi = json['title_marathi'];
    titleHindi = json['title_hindi'];
    descMarathi = json['desc_marathi'];
    descHindi = json['desc_hindi'];
    isDeleted = json['is_deleted'];
    deletedDatetime = json['deleted_datetime'];
    deletedByUserid = json['deleted_by_userid'];
    status = json['status'];
    offerPublishStatus = json['offer_publish_status'];
    createdDatetime = json['created_datetime'];
    titleEnglish = json['title_english'];
    descEnglish = json['desc_english'];
    lastUpdatedUserId = json['last_updated_user_id'];
    lastUpdatedDatetime = json['last_updated_datetime'];
    approvedDatetime = json['approved_datetime'];
    approvedByUserId = json['approved_by_user_id'];
    rejectedDatetime = json['rejected_datetime'];
    rejectedByUserId = json['rejected_by_user_id'];
    price = json['price'];
    minUnit = json['min_unit'];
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
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    mediaType = json['media_type'];
    requested = json['requested'];
    orgImage = json['org_image'];
    imageMaxColor = json['image_max_color'];
    imageMinColor = json['image_min_color'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['offer_id'] = offerId;
    data['random'] = random;
    data['id'] = id;
    data['user_id'] = userId;
    data['media_id'] = mediaId;
    data['for'] = forr;
    data['for_item_id'] = forItemId;
    data['for_item_uuid'] = forItemUuid;
    data['title'] = title;
    data['description'] = description;
    data['offer_type'] = offerType;
    data['amount'] = amount;
    data['free_item'] = freeItem;
    data['percentage_discount'] = percentageDiscount;
    data['currency'] = currency;
    data['disclaimer'] = disclaimer;
    data['valid_date'] = validDate;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['valid_start_date'] = validStartDate;
    data['title_marathi'] = titleMarathi;
    data['title_hindi'] = titleHindi;
    data['desc_marathi'] = descMarathi;
    data['desc_hindi'] = descHindi;
    data['is_deleted'] = isDeleted;
    data['deleted_datetime'] = deletedDatetime;
    data['deleted_by_userid'] = deletedByUserid;
    data['status'] = status;
    data['offer_publish_status'] = offerPublishStatus;
    data['created_datetime'] = createdDatetime;
    data['title_english'] = titleEnglish;
    data['desc_english'] = descEnglish;
    data['last_updated_user_id'] = lastUpdatedUserId;
    data['last_updated_datetime'] = lastUpdatedDatetime;
    data['approved_datetime'] = approvedDatetime;
    data['approved_by_user_id'] = approvedByUserId;
    data['rejected_datetime'] = rejectedDatetime;
    data['rejected_by_user_id'] = rejectedByUserId;
    data['price'] = price;
    data['min_unit'] = minUnit;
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
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['media_type'] = mediaType;
    data['requested'] = requested;
    data['org_image'] = orgImage;
    data['image_max_color'] = imageMaxColor;
    data['image_min_color'] = imageMinColor;
    return data;
  }
}
