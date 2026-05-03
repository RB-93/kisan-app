class PavCompaniesResponse {
  String? responseCode;
  String? message;
  String? success;
  Data? data;
  int? count;
  int? timeInMillis;

  PavCompaniesResponse(
      {this.responseCode,
      this.message,
      this.success,
      this.data,
      this.count,
      this.timeInMillis});

  PavCompaniesResponse.fromJson(Map<String, dynamic> json) {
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
  List<Company>? list;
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
      list = <Company>[];
      json['list'].forEach((v) {
        list!.add(Company.fromJson(v));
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

class Company {
  int? userId;
  String? organisationName;
  String? brandname;
  String? brandnameMarathi;
  String? brandnameHindi;
  String? imageBigthumbUrl;
  String? imageMaxColor;
  String? imageMinColor;
  String? createdOn;
  String? lastModifiedOn;
  String? lastActiveDatetime;
  String? brandnameKannada;
  String? brandnameGujarati;
  String? brandnameTelugu;
  String? brandnameTamil;
  String? brandnamePunjabi;
  int? topListing;
  String? standNumbers;
  int? products;
  String? brandnameLanguage;

  Company(
      {this.userId,
      this.organisationName,
      this.brandname,
      this.brandnameMarathi,
      this.brandnameHindi,
      this.imageBigthumbUrl,
      this.imageMaxColor,
      this.imageMinColor,
      this.createdOn,
      this.lastModifiedOn,
      this.lastActiveDatetime,
      this.brandnameKannada,
      this.brandnameGujarati,
      this.brandnameTelugu,
      this.brandnameTamil,
      this.brandnamePunjabi,
      this.topListing,
      this.standNumbers,
      this.products,
      this.brandnameLanguage});

  Company.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    organisationName = json['organisation_name'];
    brandname = json['brandname'];
    brandnameMarathi = json['brandname_marathi'];
    brandnameHindi = json['brandname_hindi'];
    imageBigthumbUrl = json['image_bigthumb_url'];
    imageMaxColor = json['image_max_color'];
    imageMinColor = json['image_min_color'];
    createdOn = json['created_on'];
    lastModifiedOn = json['last_modified_on'];
    lastActiveDatetime = json['last_active_datetime'];
    brandnameKannada = json['brandname_kannada'];
    brandnameGujarati = json['brandname_gujarati'];
    brandnameTelugu = json['brandname_telugu'];
    brandnameTamil = json['brandname_tamil'];
    brandnamePunjabi = json['brandname_punjabi'];
    topListing = json['top_listing'];
    standNumbers = json['stand_numbers'];
    products = json['products'];
    brandnameLanguage = json['brandname_language'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['organisation_name'] = organisationName;
    data['brandname'] = brandname;
    data['brandname_marathi'] = brandnameMarathi;
    data['brandname_hindi'] = brandnameHindi;
    data['image_bigthumb_url'] = imageBigthumbUrl;
    data['image_max_color'] = imageMaxColor;
    data['image_min_color'] = imageMinColor;
    data['created_on'] = createdOn;
    data['last_modified_on'] = lastModifiedOn;
    data['last_active_datetime'] = lastActiveDatetime;
    data['brandname_kannada'] = brandnameKannada;
    data['brandname_gujarati'] = brandnameGujarati;
    data['brandname_telugu'] = brandnameTelugu;
    data['brandname_tamil'] = brandnameTamil;
    data['brandname_punjabi'] = brandnamePunjabi;
    data['top_listing'] = topListing;
    data['stand_numbers'] = standNumbers;
    data['products'] = products;
    data['brandname_language'] = brandnameLanguage;
    return data;
  }
}
