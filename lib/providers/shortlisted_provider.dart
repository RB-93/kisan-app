import 'package:flutter/widgets.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/apis/apis.dart';
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/model/company.dart';
import 'package:kisan_lite/model/product.dart';

class ShortlistedProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  ShortListType shortListType = ShortListType.product;

  PageController pageController = PageController(initialPage: 0);

  late PagingController<int, Product> productsPagingController;
  late PagingController<int, Company> companiesPagingController;

  void initPagingControllers() {
    initProductPagingController();
    initCompanyPagingController();
  }

  late int noOfProducts;
  late int noOfCompanies;

  int get totalProductPages {
    return noOfProducts > 0 ? (noOfProducts / 10).ceil() : 1;
  }

  int get totalCompanyPages {
    return noOfCompanies > 0 ? (noOfCompanies / 10).ceil() : 1;
  }

  void initialize() {
    products.clear();
    companies.clear();
  }

  List<Product> products = [];

  List<Company> companies = [];

  void changeType(ShortListType type) {
    shortListType = type;
    notifyListeners();

    switch (type) {
      case ShortListType.product:
        {
          pageController.animateToPage(
            0,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
          );
          return;
        }
      case ShortListType.company:
        {
          pageController.animateToPage(
            1,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
          );
          return;
        }
    }
  }

  void changePageFromInt(int pageIndex) {
    switch (pageIndex) {
      case 0:
        {
          shortListType = ShortListType.product;
        }
        break;
      case 1:
        {
          shortListType = ShortListType.company;
        }
        break;
    }

    notifyListeners();
  }

  Future<void> loadInitialProducts() async {
    final response = await _api.getFavProducts(pageNo: 1);

    noOfProducts = response['data']['products'] ?? 0;

    products.clear();

    for (final p in response['data']['list']) {
      products.add(Product.fromJson(p));
    }

    if (noOfProducts > 10) {
      productsPagingController.appendPage(
        products,
        2,
      );
    } else {
      productsPagingController.appendLastPage(products);
    }

    products.clear();
  }

  Future<void> loadInitialCompanies() async {
    final response = await _api.getFavCompanies(pageNo: 1);

    noOfCompanies = response['data']['companies'] ?? 0;

    companies.clear();

    for (final c in response['data']['list']) {
      companies.add(Company.fromJson(c));
    }

    if (noOfCompanies > 10) {
      companiesPagingController.appendPage(
        companies,
        2,
      );
    } else {
      companiesPagingController.appendLastPage(companies);
    }

    companies.clear();
  }

  Future<void> loadMoreProducts(int pageKey) async {
    final response = await _api.getFavProducts(pageNo: pageKey);

    for (final p in response['data']['list']) {
      products.add(Product.fromJson(p));
    }

    if (totalProductPages == pageKey) {
      productsPagingController.appendLastPage(products);
    } else {
      final newPageKey = pageKey + 1;
      productsPagingController.appendPage(
        products,
        newPageKey,
      );
    }
  }

  Future<void> loadMoreCompanies(int pageKey) async {
    final response = await _api.getFavCompanies(pageNo: pageKey);

    for (final c in response['data']['list']) {
      companies.add(Company.fromJson(c));
    }

    if (totalCompanyPages == pageKey) {
      companiesPagingController.appendLastPage(companies);
    } else {
      final newPageKey = pageKey + 1;
      companiesPagingController.appendPage(
        companies,
        newPageKey,
      );
    }
  }

  void initProductPagingController() {
    productsPagingController = PagingController(firstPageKey: 1);
    productsPagingController.addPageRequestListener((pageKey) {
      logger.i('Producct page : $pageKey');
      if (pageKey > 1) {
        loadMoreProducts(pageKey);
      }
    });
  }

  void initCompanyPagingController() {
    companiesPagingController = PagingController(firstPageKey: 1);

    companiesPagingController.addPageRequestListener((pageKey) {
      if (pageKey > 1) {
        loadMoreCompanies(pageKey);
      }
    });
  }

  Future<void> refreshProducts() async {
    initProductPagingController();
    notifyListeners();
    productsPagingController.refresh();
    await loadInitialProducts();
    notifyListeners();
  }

  Future<void> refreshCompanies() async {
    initCompanyPagingController();
    notifyListeners();
    companiesPagingController.refresh();
    await loadInitialCompanies();
    notifyListeners();
  }

  Future loadInitialData() async {
    await loadInitialCompanies();
    await loadInitialProducts();
  }
}

enum ShortListType {
  product,
  company,
}
