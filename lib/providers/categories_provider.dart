import 'package:flutter/material.dart';
import 'package:kisan_lite/model/category_details.dart';
import 'package:kisan_lite/model/top_adds.dart';

import '../apis/apis.dart';

class CategoriesProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  final List<Records> subCategoryAdsList = [];

  late int pavilionId;

  Future<CategoryDetails> getCategoryDetails(int id) async {
    final data = await _api.getSubcategory(id);

    return CategoryDetails.fromJson(data);
  }

  Future<List<Records>> getAdsForCategoryDetails(int id) async {
    pavilionId = id;
    final response = await _api.getAdsForSubcategory(id);

    subCategoryAdsList.clear();

    for (final ad in response) {
      final record = Records.fromJson(ad);

      subCategoryAdsList.add(record);
    }

    return subCategoryAdsList;
  }
}
