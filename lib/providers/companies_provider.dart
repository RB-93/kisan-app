import 'package:flutter/material.dart';
import 'package:kisan_lite/model/representative.dart';

import '../apis/apis.dart';
import '../helpers/logger.dart';
import '../model/company.dart';
import '../model/company_details_response.dart';

class CompaniesProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  List<Company> allCompanies = [];

  List<Representative> representatives = [];

  CompanyDetails? selectedCompany;

  Future<void> getCompanies() async {
    final response = await _api.allCompanies();

    allCompanies.clear();

    for (final i in response['data']['list']) {
      allCompanies.add(Company.fromJson(i));
    }

    notifyListeners();
  }

  Future<void> getCompanyDetails(int companyId) async {
    final response = await _api.companyDetails(companyId);

    selectedCompany = CompanyDetailsResponse.fromJson(response).data;
    notifyListeners();
  }

  Future<void> getRepresentatives(int companyId) async {
    representatives.clear();

    try {
      final response = await _api.getRepresentatives(companyId);

      if (response['success'] == 'true') {
        for (final r in response['data']) {
          representatives.add(Representative.fromJson(r));
        }
      }
    } catch (e, s) {
      logger.e(
          '[companies_provider.dart > getRepresentatives()] Get Representative failed $e\n$s');
    } finally {
      notifyListeners();
    }
  }

  Future<bool> sendCallbackRequest({
    required int companyId,
    required int? productId,
    required int userId,
  }) async {
    try {
      final response = await _api.sendCallbackRequest(
        companyId: companyId,
        productId: productId,
        userId: userId,
      );
      if (response['success'] == 'true') {
        return true;
      }
    } catch (e, s) {
      logger.e(
          '[companies_provider.dart > sendCallbakcRequest()] Send Callback request failed $e\n$s');
    }

    return false;
  }

  Future<bool> individualCallback({
    required int? productId,
    required int companyId,
    required int exhId,
    required int userId,
    required CallBackAction action,
  }) async {
    try {
      final response = await _api.sendIndividualRequest(
        productId: productId,
        companyId: companyId,
        exhId: exhId,
        userId: userId,
        action: action == CallBackAction.call ? 'call' : 'whatsapp',
      );
      if (response['success'] == 'true') {
        return true;
      }
    } catch (e, s) {
      logger.e(
          '[companies_provider.dart > individualCallback() ] Send Callback request failed $e\n$s');
    }

    return false;
  }

  Future<String?> sendMeetingRequest({
    required int companyId,
    required int productId,
    required int userId,
    String orgName = '',
    String meetingInterestList = '',
    String message = '',
  }) async {
    try {
      final response = await _api.sendMeetingRequest(
        companyId: companyId,
        productId: productId,
        userId: userId,
        orgName: orgName,
        interest: meetingInterestList,
        message: message,
      );

      return response['message'] ?? 'Send Meeting request failed';
    } catch (e, s) {
      logger.e(
          '[companies_provider.dart > sendMeetingRequest()] Send Meeting request failed $e\n$s');
      return null;
    }
  }

  Future<void> companyVisited({
    required int companyId,
    required int userId,
  }) async {
    await _api.companyVisited(
      userId: userId,
      companyId: companyId,
    );
  }

  Future<bool> likeDislikeCompany(int userId) async {
    final response =
        await _api.likeDislikeCompany(userId, selectedCompany!.userId!);

    if (response['success'] == 'true') {
      return true;
    } else {
      return false;
    }
  }
}

enum CallBackAction {
  call,
  whatsapp,
}
