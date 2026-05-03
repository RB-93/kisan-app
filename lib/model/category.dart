class Category {
  int? id;
  String? name;
  String? imageUrl;
  int? seqNo;
  bool? isActive;
  bool? allowToAddByUser;
  String? appImageUrl;
  String? color;
  String? imgType;
  String? appNameEnglish;
  String? appNameMarathi;
  String? appNameHindi;
  String? appNameKannada;
  String? appNameGujarati;
  String? appNameTamil;
  String? appNameTelugu;
  String? appNamePunjabi;
  String? appNameLanguage;

  Category({
    this.id,
    this.name,
    this.imageUrl,
    this.seqNo,
    this.isActive,
    this.allowToAddByUser,
    this.appImageUrl,
    this.color,
    this.imgType,
    this.appNameEnglish,
    this.appNameMarathi,
    this.appNameHindi,
    this.appNameKannada,
    this.appNameGujarati,
    this.appNameTamil,
    this.appNameTelugu,
    this.appNamePunjabi,
    this.appNameLanguage,
  });

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    imageUrl = json['image_url'];
    seqNo = json['seq_no'];
    isActive = json['is_active'];
    allowToAddByUser = json['allow_to_add_by_user'];
    appImageUrl = json['app_image_url'];
    color = json['color'];
    imgType = json['img_type'];
    appNameEnglish = json['app_name_english'];
    appNameMarathi = json['app_name_marathi'];
    appNameHindi = json['app_name_hindi'];
    appNameKannada = json['app_name_kannada'];
    appNameGujarati = json['app_name_gujarati'];
    appNameTamil = json['app_name_tamil'];
    appNameTelugu = json['app_name_telugu'];
    appNamePunjabi = json['app_name_punjabi'];
    appNameLanguage = json['app_name_language'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image_url'] = imageUrl;
    data['seq_no'] = seqNo;
    data['is_active'] = isActive;
    data['allow_to_add_by_user'] = allowToAddByUser;
    data['app_image_url'] = appImageUrl;
    data['color'] = color;
    data['img_type'] = imgType;
    data['app_name_english'] = appNameEnglish;
    data['app_name_marathi'] = appNameMarathi;
    data['app_name_hindi'] = appNameHindi;
    data['app_name_kannada'] = appNameKannada;
    data['app_name_gujarati'] = appNameGujarati;
    data['app_name_tamil'] = appNameTamil;
    data['app_name_telugu'] = appNameTelugu;
    data['app_name_punjabi'] = appNamePunjabi;
    data['app_name_language'] = appNameLanguage;
    return data;
  }
}
