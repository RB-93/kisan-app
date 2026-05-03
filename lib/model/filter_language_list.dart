class FilterLanguageListParse {
  int? cnt;
  String language;

  FilterLanguageListParse({
    required this.language,
    this.cnt,
  });

  factory FilterLanguageListParse.fromJson(Map<String, dynamic> json) =>
      FilterLanguageListParse(
        language: json["language"],
        cnt: json["cnt"],
      );
}
