class Representative {
  int? userId;
  String? id;
  String? forr;
  int? forItemId;
  dynamic forItemUuid;
  String? mobile;
  String? email;
  dynamic designation;
  String? languages;
  String? createdDatetime;
  int? createdByUserid;
  String? lastUpdatedDatetime;
  int? lastUpdateByUserid;
  dynamic deletedDatetime;
  dynamic deletedByUserid;
  bool? isDeleted;
  bool? contactPhone;
  bool? contactWhatsapp;
  bool? callerId;
  dynamic whoContact;
  String? pavilionIds;
  String? imageUrl;
  String? firstName;
  String? lastName;
  String? status;

  Representative({
    this.userId,
    this.id,
    this.forr,
    this.forItemId,
    this.forItemUuid,
    this.mobile,
    this.email,
    this.designation,
    this.languages,
    this.createdDatetime,
    this.createdByUserid,
    this.lastUpdatedDatetime,
    this.lastUpdateByUserid,
    this.deletedDatetime,
    this.deletedByUserid,
    this.isDeleted,
    this.contactPhone,
    this.contactWhatsapp,
    this.callerId,
    this.whoContact,
    this.pavilionIds,
    this.imageUrl,
    this.firstName,
    this.lastName,
    this.status,
  });

  Representative.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    id = json['id'];
    forr = json['for'];
    forItemId = json['for_item_id'];
    forItemUuid = json['for_item_uuid'];
    mobile = json['mobile'];
    email = json['email'];
    designation = json['designation'];
    languages = json['languages'];
    createdDatetime = json['created_datetime'];
    createdByUserid = json['created_by_userid'];
    lastUpdatedDatetime = json['last_updated_datetime'];
    lastUpdateByUserid = json['last_update_by_userid'];
    deletedDatetime = json['deleted_datetime'];
    deletedByUserid = json['deleted_by_userid'];
    isDeleted = json['is_deleted'];
    contactPhone = json['contact_phone'];
    contactWhatsapp = json['contact_whatsapp'];
    callerId = json['caller_id'];
    whoContact = json['who_contact'];
    pavilionIds = json['pavilion_ids'];
    imageUrl = json['image_url'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['id'] = id;
    data['for'] = forr;
    data['for_item_id'] = forItemId;
    data['for_item_uuid'] = forItemUuid;
    data['mobile'] = mobile;
    data['email'] = email;
    data['designation'] = designation;
    data['languages'] = languages;
    data['created_datetime'] = createdDatetime;
    data['created_by_userid'] = createdByUserid;
    data['last_updated_datetime'] = lastUpdatedDatetime;
    data['last_update_by_userid'] = lastUpdateByUserid;
    data['deleted_datetime'] = deletedDatetime;
    data['deleted_by_userid'] = deletedByUserid;
    data['is_deleted'] = isDeleted;
    data['contact_phone'] = contactPhone;
    data['contact_whatsapp'] = contactWhatsapp;
    data['caller_id'] = callerId;
    data['who_contact'] = whoContact;
    data['pavilion_ids'] = pavilionIds;
    data['image_url'] = imageUrl;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['status'] = status;
    return data;
  }
}
