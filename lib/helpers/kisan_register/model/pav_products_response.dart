class PavProductsResponse {
  String? responseCode;
  String? message;
  String? success;
  Data? data;
  int? count;
  int? timeInMillis;

  PavProductsResponse(
      {this.responseCode,
      this.message,
      this.success,
      this.data,
      this.count,
      this.timeInMillis});

  PavProductsResponse.fromJson(Map<String, dynamic> json) {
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
  int? companies;
  int? products;
  List<ProductList>? list;
  int? shuffledIndex1;
  int? shuffledIndex2;
  int? maxId;

  Data(
      {this.companies,
      this.products,
      this.list,
      this.shuffledIndex1,
      this.shuffledIndex2,
      this.maxId});

  Data.fromJson(Map<String, dynamic> json) {
    companies = json['companies'];
    products = json['products'];
    if (json['list'] != null) {
      list = <ProductList>[];
      json['list'].forEach((v) {
        list!.add(ProductList.fromJson(v));
      });
    }
    shuffledIndex1 = json['shuffled_index1'];
    shuffledIndex2 = json['shuffled_index2'];
    maxId = json['max_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['companies'] = companies;
    data['products'] = products;
    if (list != null) {
      data['list'] = list!.map((v) => v.toJson()).toList();
    }
    data['shuffled_index1'] = shuffledIndex1;
    data['shuffled_index2'] = shuffledIndex2;
    data['max_id'] = maxId;
    return data;
  }
}

class ProductList {
  int? userId;
  int? id;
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
  dynamic minUnit;
  String? status;
  bool? isDeleted;
  String? deletedDatetime;
  String? deletedByUserid;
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

  ProductList(
      {this.userId,
      this.id,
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
      this.brandnameLanguage});

  ProductList.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    id = json['id'];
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
    data['user_id'] = userId;
    data['id'] = id;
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
