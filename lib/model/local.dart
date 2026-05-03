class Local {
  String? id;
  String? key;
  String? createdDatetime;
  String? updatedDatetime;
  String? mr;
  String? hi;
  String? en;
  String? kn;
  String? gu;
  String? te;
  String? ta;
  String? pa;

  Local({
    this.id,
    this.key,
    this.createdDatetime,
    this.updatedDatetime,
    this.mr,
    this.hi,
    this.en,
    this.kn,
    this.gu,
    this.te,
    this.ta,
    this.pa,
  });

  Local.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    key = json['key'];
    createdDatetime = json['created_datetime'];
    updatedDatetime = json['updated_datetime'];
    mr = json['mr'];
    hi = json['hi'];
    en = json['en'];
    kn = json['kn'];
    gu = json['gu'];
    te = json['te'];
    ta = json['ta'];
    pa = json['pa'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['key'] = key;
    data['created_datetime'] = createdDatetime;
    data['updated_datetime'] = updatedDatetime;
    data['mr'] = mr;
    data['hi'] = hi;
    data['en'] = en;
    data['kn'] = kn;
    data['gu'] = gu;
    data['te'] = te;
    data['ta'] = ta;
    data['pa'] = pa;
    return data;
  }
}
