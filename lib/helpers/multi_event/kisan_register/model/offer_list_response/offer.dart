import 'package:intl/intl.dart';

class Offer {
  String? id;
  int? companyUserid;
  String? offerTitle;
  String? imageUrl;
  String? offerDetails;
  String? validityTill;
  String? startDate;
  String? endDate;
  bool? isActive;
  String? eventcode;
  int? eventId;
  String? brandname;
  String? imageBigthumbUrl;
  String? isOpted;

  String get dateInDMY {
    if (validityTill != null) {
      final formattedDate =
          DateFormat('dd MMMM yyyy').format(DateTime.parse(validityTill!));
      return formattedDate;
    }
    return '';
  }

  Offer({
    this.id,
    this.companyUserid,
    this.offerTitle,
    this.imageUrl,
    this.offerDetails,
    this.validityTill,
    this.startDate,
    this.endDate,
    this.isActive,
    this.eventcode,
    this.eventId,
    this.brandname,
    this.imageBigthumbUrl,
    this.isOpted,
  });

  factory Offer.fromJson(Map<String, Object?> json) => Offer(
        id: json['id'] as String?,
        companyUserid: json['company_userid'] as int?,
        offerTitle: json['offer_title'] as String?,
        imageUrl: json['image_url'] as String?,
        offerDetails: json['offer_details'] as String?,
        validityTill: json['validity_till'] as String?,
        startDate: json['start_date'] as String?,
        endDate: json['end_date'] as String?,
        isActive: json['is_active'] as bool?,
        eventcode: json['eventcode'] as String?,
        eventId: json['event_id'] as int?,
        brandname: json['brandname'] as String?,
        imageBigthumbUrl: json['image_bigthumb_url'] as String?,
        isOpted: json['is_opted'] as dynamic,
      );

  Map<String, Object?> toJson() => {
        'id': id,
        'company_userid': companyUserid,
        'offer_title': offerTitle,
        'image_url': imageUrl,
        'offer_details': offerDetails,
        'validity_till': validityTill,
        'start_date': startDate,
        'end_date': endDate,
        'is_active': isActive,
        'eventcode': eventcode,
        'event_id': eventId,
        'brandname': brandname,
        'image_bigthumb_url': imageBigthumbUrl,
        'is_opted': isOpted,
      };
}
