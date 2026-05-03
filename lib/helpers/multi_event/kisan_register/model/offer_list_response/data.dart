import 'offer.dart';

class Data {
  List<Offer>? offers;

  Data({this.offers});

  factory Data.fromJson(Map<String, Object?> json) => Data(
        offers: (json['offers'] as List<dynamic>?)
            ?.map((e) => Offer.fromJson(e as Map<String, Object?>))
            .toList(),
      );

  Map<String, Object?> toJson() => {
        'offers': offers?.map((e) => e.toJson()).toList(),
      };
}
