import 'data.dart';

class OfferListData {
  int? responseCode;
  String? message;
  String? success;
  Data? data;
  int? count;
  int? timeInMillis;

  OfferListData({
    this.responseCode,
    this.message,
    this.success,
    this.data,
    this.count,
    this.timeInMillis,
  });

  factory OfferListData.fromJson(Map<String, Object?> json) => OfferListData(
        responseCode: json['response_code'] as int?,
        message: json['message'] as String?,
        success: json['success'] as String?,
        data: json['data'] == null
            ? null
            : Data.fromJson(json['data']! as Map<String, Object?>),
        count: json['count'] as int?,
        timeInMillis: json['timeInMillis'] as int?,
      );

  Map<String, Object?> toJson() => {
        'response_code': responseCode,
        'message': message,
        'success': success,
        'data': data?.toJson(),
        'count': count,
        'timeInMillis': timeInMillis,
      };
}
