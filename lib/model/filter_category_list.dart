class FilterCategoryListParse {
  int eventCount, cId;
  String? cName, cImageUrl;

  FilterCategoryListParse({
    required this.cId,
    required this.cName,
    required this.cImageUrl,
    required this.eventCount,
  });

  factory FilterCategoryListParse.fromJson(Map<String, dynamic> json) =>
      FilterCategoryListParse(
        cId: json["c_id"],
        cName: json["c_name"],
        cImageUrl: json["c_image_url"],
        eventCount: json["event_count"],
      );
}
