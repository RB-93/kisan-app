class Product {
  int? id;
  int? userId;
  DateTime? createdDatetime;
  String? titleEnglish;
  String? titleMarathi;
  String? titleHindi;
  String? descEnglish;
  String? descMarathi;
  String? descHindi;
  int? lastUpdatedUserId;
  DateTime? lastUpdatedDatetime;
  DateTime? approvedDatetime;
  DateTime? rejectedDatetime;
  int? rejectedByUserId;
  double? price;
  String? currency;
  dynamic minUnit;
  String? status;
  int? approvedByUserId;
  bool? isDeleted;
  DateTime? deletedDatetime;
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

  Product({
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
    this.rejectedDatetime,
    this.rejectedByUserId,
    this.price,
    this.currency,
    this.minUnit,
    this.status,
    this.approvedByUserId,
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

  factory Product.fromJson(Map<String, Object?> json) => Product(
        id: json['id'] as int?,
        userId: json['user_id'] as int?,
        createdDatetime: json['created_datetime'] == null
            ? null
            : DateTime.parse(json['created_datetime']! as String),
        titleEnglish: json['title_english'] as String?,
        titleMarathi: json['title_marathi'] as String?,
        titleHindi: json['title_hindi'] as String?,
        descEnglish: json['desc_english'] as String?,
        descMarathi: json['desc_marathi'] as String?,
        descHindi: json['desc_hindi'] as String?,
        lastUpdatedUserId: json['last_updated_user_id'] as int?,
        lastUpdatedDatetime: json['last_updated_datetime'] == null
            ? null
            : DateTime.parse(json['last_updated_datetime']! as String),
        approvedDatetime: json['approved_datetime'] == null
            ? null
            : DateTime.parse(json['approved_datetime']! as String),
        rejectedDatetime: json['rejected_datetime'] == null
            ? null
            : DateTime.parse(json['rejected_datetime']! as String),
        rejectedByUserId: json['rejected_by_user_id'] as int?,
        price: json['price'] as double?,
        currency: json['currency'] as String?,
        minUnit: json['min_unit'] as dynamic,
        status: json['status'] as String?,
        approvedByUserId: json['approved_by_user_id'] as int?,
        isDeleted: json['is_deleted'] as bool?,
        deletedDatetime: json['deleted_datetime'] == null
            ? null
            : DateTime.parse(json['deleted_datetime']! as String),
        deletedByUserid: json['deleted_by_userid'] as int?,
        featured: json['featured'] as bool?,
        isPublished: json['is_published'] as bool?,
        titleKannada: json['title_kannada'] as String?,
        titleGujarati: json['title_gujarati'] as String?,
        titleTelugu: json['title_telugu'] as String?,
        titleTamil: json['title_tamil'] as String?,
        titlePunjabi: json['title_punjabi'] as String?,
        descKannada: json['desc_kannada'] as String?,
        descGujarati: json['desc_gujarati'] as String?,
        descTelugu: json['desc_telugu'] as String?,
        descTamil: json['desc_tamil'] as String?,
        descPunjabi: json['desc_punjabi'] as String?,
        titleBengali: json['title_bengali'] as String?,
        titleMalayalam: json['title_malayalam'] as String?,
        titleOriya: json['title_oriya'] as String?,
        descBengali: json['desc_bengali'] as String?,
        descMalayalam: json['desc_malayalam'] as String?,
        descOriya: json['desc_oriya'] as String?,
        organisationName: json['organisation_name'] as String?,
        brandname: json['brandname'] as String?,
        brandnameMarathi: json['brandname_marathi'] as String?,
        brandnameHindi: json['brandname_hindi'] as String?,
        brandnameKannada: json['brandname_kannada'] as String?,
        brandnameGujarati: json['brandname_gujarati'] as String?,
        brandnameTelugu: json['brandname_telugu'] as String?,
        brandnameTamil: json['brandname_tamil'] as String?,
        brandnamePunjabi: json['brandname_punjabi'] as String?,
        imageBigthumbUrl: json['image_bigthumb_url'] as String?,
        mediaUrl: json['media_url'] as String?,
        bigthumbUrl: json['bigthumb_url'] as String?,
        smallthumbUrl: json['smallthumb_url'] as String?,
        mediaType: json['media_type'] as String?,
        imageMaxColor: json['image_max_color'] as String?,
        imageMinColor: json['image_min_color'] as String?,
        topListing: json['top_listing'] as int?,
        titleLanguage: json['title_language'] as String?,
        descriptionLanguage: json['description_language'] as String?,
        brandnameLanguage: json['brandname_language'] as String?,
      );

  Map<String, Object?> toJson() => {
        'id': id,
        'user_id': userId,
        'created_datetime': createdDatetime?.toIso8601String(),
        'title_english': titleEnglish,
        'title_marathi': titleMarathi,
        'title_hindi': titleHindi,
        'desc_english': descEnglish,
        'desc_marathi': descMarathi,
        'desc_hindi': descHindi,
        'last_updated_user_id': lastUpdatedUserId,
        'last_updated_datetime': lastUpdatedDatetime?.toIso8601String(),
        'approved_datetime': approvedDatetime?.toIso8601String(),
        'rejected_datetime': rejectedDatetime,
        'rejected_by_user_id': rejectedByUserId,
        'price': price,
        'currency': currency,
        'min_unit': minUnit,
        'status': status,
        'approved_by_user_id': approvedByUserId,
        'is_deleted': isDeleted,
        'deleted_datetime': deletedDatetime,
        'deleted_by_userid': deletedByUserid,
        'featured': featured,
        'is_published': isPublished,
        'title_kannada': titleKannada,
        'title_gujarati': titleGujarati,
        'title_telugu': titleTelugu,
        'title_tamil': titleTamil,
        'title_punjabi': titlePunjabi,
        'desc_kannada': descKannada,
        'desc_gujarati': descGujarati,
        'desc_telugu': descTelugu,
        'desc_tamil': descTamil,
        'desc_punjabi': descPunjabi,
        'title_bengali': titleBengali,
        'title_malayalam': titleMalayalam,
        'title_oriya': titleOriya,
        'desc_bengali': descBengali,
        'desc_malayalam': descMalayalam,
        'desc_oriya': descOriya,
        'organisation_name': organisationName,
        'brandname': brandname,
        'brandname_marathi': brandnameMarathi,
        'brandname_hindi': brandnameHindi,
        'brandname_kannada': brandnameKannada,
        'brandname_gujarati': brandnameGujarati,
        'brandname_telugu': brandnameTelugu,
        'brandname_tamil': brandnameTamil,
        'brandname_punjabi': brandnamePunjabi,
        'image_bigthumb_url': imageBigthumbUrl,
        'media_url': mediaUrl,
        'bigthumb_url': bigthumbUrl,
        'smallthumb_url': smallthumbUrl,
        'media_type': mediaType,
        'image_max_color': imageMaxColor,
        'image_min_color': imageMinColor,
        'top_listing': topListing,
        'title_language': titleLanguage,
        'description_language': descriptionLanguage,
        'brandname_language': brandnameLanguage,
      };
}
