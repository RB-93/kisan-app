class GetPavilionsResponse {
  String? responseCode;
  String? message;
  String? success;
  PavilionsData? data;
  int? count;
  int? timeInMillis;

  GetPavilionsResponse({
    this.responseCode,
    this.message,
    this.success,
    this.data,
    this.count,
    this.timeInMillis,
  });

  GetPavilionsResponse.fromJson(Map<String, dynamic> json) {
    responseCode = json['response_code'];
    message = json['message'];
    success = json['success'];
    data = json['data'] != null ? PavilionsData.fromJson(json['data']) : null;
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

class PavilionsData {
  List<PavilionsList>? list;
  int? companies;
  int? products;

  PavilionsData({
    this.list,
    this.companies,
    this.products,
  });

  PavilionsData.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <PavilionsList>[];
      json['list'].forEach((v) {
        list!.add(PavilionsList.fromJson(v));
      });
    }
    companies = json['companies'];
    products = json['products'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (list != null) {
      data['list'] = list!.map((v) => v.toJson()).toList();
    }
    data['companies'] = companies;
    data['products'] = products;
    return data;
  }
}

class PavilionsList {
  int? id;
  List<int>? eventIds;
  String? name;
  String? code;
  String? description;
  String? imageUrl;
  bool? isActive;
  String? themeColor;

  PavilionsList({
    this.id,
    this.eventIds,
    this.name,
    this.code,
    this.description,
    this.imageUrl,
    this.isActive,
    this.themeColor,
  });

  PavilionsList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventIds = json['event_ids'].cast<int>();
    name = json['name'];
    code = json['code'];
    description = json['description'];
    imageUrl = json['image_url'];
    isActive = json['is_active'];
    themeColor = json['theme_color'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['event_ids'] = eventIds;
    data['name'] = name;
    data['code'] = code;
    data['description'] = description;
    data['image_url'] = imageUrl;
    data['is_active'] = isActive;
    data['theme_color'] = themeColor;
    return data;
  }
}
