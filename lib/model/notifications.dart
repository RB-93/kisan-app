class Notifications {
  Notifications({
    required this.totalcount,
    required this.records,
    required this.pagescount,
    required this.currentpage,
    required this.startitem,
    required this.enditem,
  });
  late final int totalcount;
  late final List<Records> records;
  late final int pagescount;
  late final int currentpage;
  late final int startitem;
  late final int enditem;

  Notifications.fromJson(Map<String, dynamic> json) {
    totalcount = json['totalcount'];
    records =
        List.from(json['records']).map((e) => Records.fromJson(e)).toList();
    pagescount = json['pagescount'];
    currentpage = json['currentpage'];
    startitem = json['startitem'];
    enditem = json['enditem'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['totalcount'] = totalcount;
    data['records'] = records.map((e) => e.toJson()).toList();
    data['pagescount'] = pagescount;
    data['currentpage'] = currentpage;
    data['startitem'] = startitem;
    data['enditem'] = enditem;
    return data;
  }
}

class Records {
  Records({
    required this.notificationUsersId,
    required this.sentDatetime,
    required this.viewedDatetime,
    required this.tappedDatetime,
    required this.viewedSource,
    required this.tappedSource,
    required this.id,
    required this.type,
    required this.cities,
    required this.createdDatetime,
    required this.scheduledDatetime,
    required this.createdByUserId,
    required this.userCount,
    required this.states,
    required this.field1,
    required this.field2,
    required this.field3,
    required this.field4,
    required this.field5,
    required this.field6,
    required this.field7,
    required this.field8,
    required this.field9,
    required this.field10,
    required this.actionId,
    required this.targetEventIds,
    required this.visitorEventIds,
    required this.expectedUserCount,
    required this.sentCount,
    required this.viewedCount,
    required this.tappedCount,
    required this.minActiveDate,
    required this.maxActiveDate,
    required this.isBlocked,
    required this.blockedDatetime,
    required this.blockedByUserid,
    required this.isOnlyFcm,
    required this.transactionId,
    required this.approvalStatus,
    required this.approvedDatetime,
    required this.approvedByUserid,
    required this.rejectedDatetime,
    required this.rejectedByUserid,
    required this.dataFetchDatetime,
    required this.totalAmount,
    required this.paidAmount,
    required this.discountAmount,
    required this.amountPerUser,
    required this.field11,
    required this.field12,
    required this.field13,
    required this.field14,
    required this.field15,
    required this.action,
    required this.minBefore,
    required this.minAfter,
  });

  late final String notificationUsersId;
  late final String? sentDatetime;
  late final String? viewedDatetime;
  late final String? tappedDatetime;
  late final String? viewedSource;
  late final String? tappedSource;
  late final String id;
  late final String type;
  late final String? cities;
  late final String createdDatetime;
  late final String scheduledDatetime;
  late final int createdByUserId;
  late final int userCount;
  late final String? states;
  late final String? field1;
  late final String? field2;
  late final String? field3;
  late final String? field4;
  late final String? field5;
  late final String? field6;
  late final String? field7;
  late final String? field8;
  late final String? field9;
  late final String? field10;
  late final String? targetEventIds;
  late final String? visitorEventIds;
  late final int? actionId;
  late final int? expectedUserCount;
  late final int? sentCount;
  late final int? viewedCount;
  late final int? tappedCount;
  late final String? minActiveDate;
  late final String? maxActiveDate;
  late final bool? isBlocked;
  late final String? blockedDatetime;
  late final int? blockedByUserid;
  late final bool? isOnlyFcm;
  late final String? transactionId;
  late final String? approvalStatus;
  late final String? approvedDatetime;
  late final int? approvedByUserid;
  late final String? rejectedDatetime;
  late final int? rejectedByUserid;
  late final String? dataFetchDatetime;
  late final double? totalAmount;
  late final double? paidAmount;
  late final double? discountAmount;
  late final double? amountPerUser;
  late final String? field11;
  late final String? field12;
  late final String? field13;
  late final String? field14;
  late final String? field15;
  late final String? action;
  late final int? minBefore;
  late final int? minAfter;

  Records.fromJson(Map<String, dynamic> json) {
    notificationUsersId = json['notification_users_id'];
    sentDatetime = json['sent_datetime'];
    viewedDatetime = json['viewed_datetime'];
    tappedDatetime = json['tapped_datetime'];
    viewedSource = json['viewed_source'];
    tappedSource = json['tapped_source'];
    id = json['id'];
    type = json['type'];
    createdDatetime = json['created_datetime'];
    scheduledDatetime = json['scheduled_datetime'];
    createdByUserId = json['created_by_user_id'];
    userCount = json['user_count'];
    states = json['states'];
    field1 = json['field1'];
    field2 = json['field2'];
    field3 = json['field3'];
    field4 = json['field4'];
    field5 = json['field5'];
    field6 = json['field6'];
    field7 = json['field7'];
    field8 = json['field8'];
    field9 = json['field9'];
    field10 = json['field10'];
    actionId = json['action_id'];
    cities = json['cities'];
    targetEventIds = json['target_event_ids'];
    visitorEventIds = json['visitors_event_ids'];
    expectedUserCount = json['expected_user_count'];
    sentCount = json['sent_count'];
    viewedCount = json['viewed_count'];
    tappedCount = json['tapped_count'];
    minActiveDate = json['min_active_date'];
    maxActiveDate = json['max_active_date'];
    isBlocked = json['is_blocked'];
    blockedDatetime = json['blocked_datetime'];
    blockedByUserid = json['blocked_by_userid'];
    isOnlyFcm = json['is_only_fcm'];
    transactionId = json['transaction_id'];
    approvalStatus = json['approval_status'];
    approvedDatetime = json['approved_datetime'];
    approvedByUserid = json['approved_by_userid'];
    rejectedDatetime = json['rejected_datetime'];
    rejectedByUserid = json['rejected_by_userid'];
    dataFetchDatetime = json['data_fetch_datetime'];
    totalAmount = json['total_amount'];
    paidAmount = json['paid_amount'];
    discountAmount = json['discount_amount'];
    amountPerUser = json['amount_per_user'];
    field11 = json['field11'];
    field12 = json['field12'];
    field13 = json['field13'];
    field14 = json['field14'];
    field15 = json['field15'];
    action = json['action'];
    minBefore = json['min_before'];
    minAfter = json['min_after'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['notification_users_id'] = notificationUsersId;
    data['sent_datetime'] = sentDatetime;
    data['viewed_datetime'] = viewedDatetime;
    data['tapped_datetime'] = tappedDatetime;
    data['cities'] = cities;
    data['viewed_source'] = viewedSource;
    data['tapped_source'] = tappedSource;
    data['id'] = id;
    data['type'] = type;
    data['created_datetime'] = createdDatetime;
    data['scheduled_datetime'] = scheduledDatetime;
    data['created_by_user_id'] = createdByUserId;
    data['user_count'] = userCount;
    data['states'] = states;
    data['field1'] = field1;
    data['field2'] = field2;
    data['field3'] = field3;
    data['field4'] = field4;
    data['field5'] = field5;
    data['field6'] = field6;
    data['field7'] = field7;
    data['field8'] = field8;
    data['field9'] = field9;
    data['field10'] = field10;
    data['target_event_ids'] = targetEventIds;
    data['visitors_event_ids'] = visitorEventIds;
    data['action_id'] = actionId;
    data['expected_user_count'] = expectedUserCount;
    data['sent_count'] = sentCount;
    data['viewed_count'] = viewedCount;
    data['tapped_count'] = tappedCount;
    data['min_active_date'] = minActiveDate;
    data['max_active_date'] = maxActiveDate;
    data['is_blocked'] = isBlocked;
    data['blocked_datetime'] = blockedDatetime;
    data['blocked_by_userid'] = blockedByUserid;
    data['is_only_fcm'] = isOnlyFcm;
    data['transaction_id'] = transactionId;
    data['approval_status'] = approvalStatus;
    data['approved_datetime'] = approvedDatetime;
    data['approved_by_userid'] = approvedByUserid;
    data['rejected_datetime'] = rejectedDatetime;
    data['rejected_by_userid'] = rejectedByUserid;
    data['data_fetch_datetime'] = dataFetchDatetime;
    data['total_amount'] = totalAmount;
    data['paid_amount'] = paidAmount;
    data['discount_amount'] = discountAmount;
    data['amount_per_user'] = amountPerUser;
    data['field11'] = field11;
    data['field12'] = field12;
    data['field13'] = field13;
    data['field14'] = field14;
    data['field15'] = field15;
    data['action'] = action;
    data['min_before'] = minBefore;
    data['min_after'] = minAfter;
    return data;
  }
}
