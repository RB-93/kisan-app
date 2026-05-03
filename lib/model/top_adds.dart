class TopAds {
  String? responseCode;
  String? message;
  String? success;
  Data? data;
  int? count;
  int? timeInMillis;

  TopAds({
    this.responseCode,
    this.message,
    this.success,
    this.data,
    this.count,
    this.timeInMillis,
  });

  TopAds.fromJson(Map<String, dynamic> json) {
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
  String? adPosition;
  String? adScreen;
  int? pavilionid;
  int? eventId;
  List<Records>? records;

  Data({
    this.adPosition,
    this.adScreen,
    this.pavilionid,
    this.eventId,
    this.records,
  });

  Data.fromJson(Map<String, dynamic> json) {
    adPosition = json['ad_position'];
    adScreen = json['ad_screen'];
    pavilionid = json['pavilionid'];
    eventId = json['event_id'];
    if (json['records'] != null) {
      records = <Records>[];
      json['records'].forEach((v) {
        records!.add(Records.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ad_position'] = adPosition;
    data['ad_screen'] = adScreen;
    data['pavilionid'] = pavilionid;
    data['event_id'] = eventId;
    if (records != null) {
      data['records'] = records!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Records {
  int? id;
  int? masterAdId;
  int? createdByUserid;
  String? createdDatetime;
  String? adPosition;
  String? adScreen;
  int? pavilionId;
  String? mediaType;
  String? mediaUrl;
  String? bigthumbUrl;
  String? smallthumbUrl;
  String? linkType;
  String? linkUrl;
  int? linkedItemId;
  String? linkedItemUuid;
  String? scheduledStartDatetime;
  String? scheduledEndDatetime;
  String? adStartDatetime;
  String? adEndDatetime;
  bool? status;
  int? views;
  int? clicks;
  bool? isDeleted;
  String? deletedDatetime;
  int? deletedByUserid;
  String? linkFor;
  int? adSliderSequence;
  int? accountType;
  String? platform;
  int? linkingId;
  int? organisationId;
  String? pavilionNameForCategory;

  Records({
    this.id,
    this.masterAdId,
    this.createdByUserid,
    this.createdDatetime,
    this.adPosition,
    this.adScreen,
    this.pavilionId,
    this.mediaType,
    this.mediaUrl,
    this.bigthumbUrl,
    this.smallthumbUrl,
    this.linkType,
    this.linkUrl,
    this.linkedItemId,
    this.linkedItemUuid,
    this.scheduledStartDatetime,
    this.scheduledEndDatetime,
    this.adStartDatetime,
    this.adEndDatetime,
    this.status,
    this.views,
    this.clicks,
    this.isDeleted,
    this.deletedDatetime,
    this.deletedByUserid,
    this.linkFor,
    this.adSliderSequence,
    this.accountType,
    this.platform,
    this.linkingId,
    this.organisationId,
    this.pavilionNameForCategory,
  });

  Records.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    masterAdId = json['master_ad_id'];
    createdByUserid = json['created_by_userid'];
    createdDatetime = json['created_datetime'];
    adPosition = json['ad_position'];
    adScreen = json['ad_screen'];
    pavilionId = json['pavilion_id'];
    mediaType = json['media_type'];
    mediaUrl = json['media_url'];
    bigthumbUrl = json['bigthumb_url'];
    smallthumbUrl = json['smallthumb_url'];
    linkType = json['link_type'];
    linkUrl = json['link_url'];
    linkedItemId = json['linked_item_id'];
    linkedItemUuid = json['linked_item_uuid'];
    scheduledStartDatetime = json['scheduled_start_datetime'];
    scheduledEndDatetime = json['scheduled_end_datetime'];
    adStartDatetime = json['ad_start_datetime'];
    adEndDatetime = json['ad_end_datetime'];
    status = json['status'];
    views = json['views'];
    clicks = json['clicks'];
    isDeleted = json['is_deleted'];
    deletedDatetime = json['deleted_datetime'];
    deletedByUserid = json['deleted_by_userid'];
    linkFor = json['link_for'];
    adSliderSequence = json['ad_slider_sequence'];
    accountType = json['account_type'];
    platform = json['platform'];
    linkingId = json['linking_id'];
    organisationId = json['organisation_id'];
    pavilionNameForCategory = json['pavilion_name_for_category'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['master_ad_id'] = masterAdId;
    data['created_by_userid'] = createdByUserid;
    data['created_datetime'] = createdDatetime;
    data['ad_position'] = adPosition;
    data['ad_screen'] = adScreen;
    data['pavilion_id'] = pavilionId;
    data['media_type'] = mediaType;
    data['media_url'] = mediaUrl;
    data['bigthumb_url'] = bigthumbUrl;
    data['smallthumb_url'] = smallthumbUrl;
    data['link_type'] = linkType;
    data['link_url'] = linkUrl;
    data['linked_item_id'] = linkedItemId;
    data['linked_item_uuid'] = linkedItemUuid;
    data['scheduled_start_datetime'] = scheduledStartDatetime;
    data['scheduled_end_datetime'] = scheduledEndDatetime;
    data['ad_start_datetime'] = adStartDatetime;
    data['ad_end_datetime'] = adEndDatetime;
    data['status'] = status;
    data['views'] = views;
    data['clicks'] = clicks;
    data['is_deleted'] = isDeleted;
    data['deleted_datetime'] = deletedDatetime;
    data['deleted_by_userid'] = deletedByUserid;
    data['link_for'] = linkFor;
    data['ad_slider_sequence'] = adSliderSequence;
    data['account_type'] = accountType;
    data['platform'] = platform;
    data['linking_id'] = linkingId;
    data['organisation_id'] = organisationId;
    data['pavilion_name_for_category'] = pavilionNameForCategory;
    return data;
  }
}
