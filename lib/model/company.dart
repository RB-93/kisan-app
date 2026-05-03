class Company {
  Company({
    required this.userId,
    required this.organisationName,
    required this.brandname,
    required this.brandnameMarathi,
    required this.brandnameHindi,
    required this.imageBigthumbUrl,
    required this.imageMaxColor,
    required this.imageMinColor,
    required this.createdOn,
    required this.lastModifiedOn,
    required this.lastActiveDatetime,
    this.brandnameKannada,
    this.brandnameGujarati,
    this.brandnameTelugu,
    this.brandnameTamil,
    this.brandnamePunjabi,
    required this.topListing,
    required this.products,
    required this.brandnameLanguage,
  });
  late final int userId;
  late final String organisationName;
  late final String brandname;
  late final String? brandnameMarathi;
  late final String? brandnameHindi;
  late final String imageBigthumbUrl;
  late final String imageMaxColor;
  late final String imageMinColor;
  late final String? createdOn;
  late final String? lastModifiedOn;
  late final String? lastActiveDatetime;
  late final String? brandnameKannada;
  late final String? brandnameGujarati;
  late final String? brandnameTelugu;
  late final String? brandnameTamil;
  late final String? brandnamePunjabi;
  late final int topListing;
  late final int? products;
  late final String? brandnameLanguage;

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
    brandnameKannada = null;
    brandnameGujarati = null;
    brandnameTelugu = null;
    brandnameTamil = null;
    brandnamePunjabi = null;
    topListing = json['top_listing'];
    products = json['products'];
    brandnameLanguage = json['brandname_language'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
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
    data['products'] = products;
    data['brandname_language'] = brandnameLanguage;
    return data;
  }
}
