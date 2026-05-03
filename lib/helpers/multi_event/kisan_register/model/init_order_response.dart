class InitOrderResponse {
  late final int responseCode;
  late final String message;
  late final String success;
  late final InitOrderResponseData data;
  late final int count;
  late final int timeInMillis;

  InitOrderResponse({
    required this.responseCode,
    required this.message,
    required this.success,
    required this.data,
    required this.count,
    required this.timeInMillis,
  });

  InitOrderResponse.fromJson(Map<String, dynamic> json) {
    responseCode = json['response_code'];
    message = json['message'];
    success = json['success'];
    data = InitOrderResponseData.fromJson(json['data']);
    count = json['count'];
    timeInMillis = json['timeInMillis'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['response_code'] = responseCode;
    data['message'] = message;
    data['success'] = success;
    data['data'] = this.data.toJson();
    data['count'] = count;
    data['timeInMillis'] = timeInMillis;
    return data;
  }
}

class InitOrderResponseData {
  late final String orderId;
  late final String razorpayKey;
  late final String razorpaySecret;
  late final double paidAmount;
  late final double totalAmount;
  late final int discountAmount;
  late final double totalDisplayAmount;
  late final double discountDisplayAmount;

  InitOrderResponseData({
    required this.orderId,
    required this.razorpayKey,
    required this.razorpaySecret,
    required this.paidAmount,
    required this.totalAmount,
    required this.discountAmount,
    required this.totalDisplayAmount,
    required this.discountDisplayAmount,
  });

  InitOrderResponseData.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    razorpayKey = json['razorpay_key'];
    razorpaySecret = json['razorpay_secret'];
    paidAmount = json['paid_amount'];
    totalAmount = json['total_amount'];
    discountAmount = json['discount_amount'];
    totalDisplayAmount = json['total_display_amount'];
    discountDisplayAmount = json['discount_display_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['order_id'] = orderId;
    data['razorpay_key'] = razorpayKey;
    data['razorpay_secret'] = razorpaySecret;
    data['paid_amount'] = paidAmount;
    data['total_amount'] = totalAmount;
    data['discount_amount'] = discountAmount;
    data['total_display_amount'] = totalDisplayAmount;
    data['discount_display_amount'] = discountDisplayAmount;
    return data;
  }
}
