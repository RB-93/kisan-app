import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/model/top_adds.dart';

import '../helpers/kisan_register/model/pav_companies_response.dart';
import '../helpers/kisan_register/model/pav_products_response.dart';
import '../helpers/multi_event/kisan_register/kisan_register.dart';

class PavillionProvider extends ChangeNotifier {
  var products = <ProductList>[];

  var companies = <Company>[];

  late PagingController<int, ProductList> productsPagingController;
  late PagingController<int, Company> companiesPagingController;

  void initPagingControllers() {
    productsPagingController = PagingController(firstPageKey: 1);
    companiesPagingController = PagingController(firstPageKey: 1);

    companiesPagingController.addPageRequestListener((pageKey) {
      if (pageKey > 1) {
        loadMoreCompanies(pageKey);
      }
    });
    productsPagingController.addPageRequestListener((pageKey) {
      if (pageKey > 1) {
        loadMoreProducts(pageKey);
      }
    });
  }

  late String selectedPavillionCode;
  int selectedPage = 0;

  late int noOfProducts;
  late int noOfCompanies;

  late List<Records> catalogueAdsList = [];

  int get totalProductPages {
    return noOfProducts > 0 ? (noOfProducts / 10).ceil() : 1;
  }

  int get totalCompanyPages {
    return noOfCompanies > 0 ? (noOfCompanies / 10).ceil() : 1;
  }

  /// For Shuffling the products
  int pIndex1 = 0;
  int pIndex2 = 0;
  int pMaxId = 0;
  int pCurrentPage = 1;

  /// For Shuffling the companies
  int cIndex1 = 0;
  int cIndex2 = 0;
  int cMaxId = 0;
  int cCurrentPage = 1;

  /// For search based results
  String? searchString;

  void initialize() {
    pIndex1 = 0;
    pIndex2 = 0;
    pMaxId = 0;

    cIndex1 = 0;
    cIndex2 = 0;
    cMaxId = 0;

    selectedPage = 0;
    pCurrentPage = 1;
    cCurrentPage = 1;
    products.clear();
    companies.clear();
  }

  Future<void> loadData(
    String pavillionCode,
    String searchString, [
    int? pavilionId,
  ]) async {
    initialize();
    selectedPavillionCode = pavillionCode;
    final presponse = await KisanEvent.getPavProducts(
      pavillionCode,
      1,
      0,
      0,
      0,
      searchString,
    );

    pIndex1 = presponse.data!.shuffledIndex1 ?? 0;
    pIndex2 = presponse.data!.shuffledIndex2 ?? 0;
    pMaxId = presponse.data!.maxId ?? 0;

    noOfProducts = presponse.data!.products ?? 0;

    products = presponse.data!.list ?? [];

    final cresponse = await KisanEvent.getPavCompanies(
      pavillionCode,
      1,
      0,
      0,
      0,
      searchString,
    );

    cIndex1 = cresponse.data!.shuffledIndex1 ?? 0;
    cIndex2 = cresponse.data!.shuffledIndex2 ?? 0;
    cMaxId = cresponse.data!.maxId ?? 0;
    noOfCompanies = cresponse.data!.companies ?? 0;

    companies = cresponse.data!.list ?? [];

    catalogueAdsList.clear();

    final adsResponse = await KisanEvent.getAdsForExhCatalogue(pavilionId);

    catalogueAdsList = adsResponse;

    if (noOfProducts > 10) {
      productsPagingController.appendPage(
        products,
        2,
      );
    } else {
      productsPagingController.appendLastPage(products);
    }

    if (noOfCompanies > 10) {
      companiesPagingController.appendPage(
        companies,
        2,
      );
    } else {
      companiesPagingController.appendLastPage(companies);
    }
  }

  PageController pageController = PageController(initialPage: 0);

  void changePage(CatalogPage page) {
    if (page == CatalogPage.products) {
      selectedPage = 0;
    } else {
      selectedPage = 1;
    }

    pageController.animateToPage(selectedPage,
        duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    notifyListeners();
  }

  void changePageIndex(CatalogPage page) {
    if (page == CatalogPage.products) {
      selectedPage = 0;
    } else {
      selectedPage = 1;
    }

    notifyListeners();
  }

  Future loadMoreProducts(int pageKey) async {
    final presponse = await KisanEvent.getPavProducts(
      selectedPavillionCode,
      pageKey,
      pIndex1,
      pIndex2,
      pMaxId,
      searchString ?? '',
    );
    products.clear();
    for (final p in presponse.data!.list!) {
      products.add(p);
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

  Future loadMoreCompanies(int pageKey) async {
    final cresponse = await KisanEvent.getPavCompanies(
      selectedPavillionCode,
      pageKey,
      pIndex1,
      pIndex2,
      pMaxId,
      searchString,
    );
    companies.clear();
    for (final c in cresponse.data!.list!) {
      companies.add(c);
    }

    if (totalProductPages == pageKey) {
      companiesPagingController.appendLastPage(companies);
    } else {
      final newPageKey = pageKey + 1;
      companiesPagingController.appendPage(
        companies,
        newPageKey,
      );
    }
  }

  void disposePagingControllers() {
    productsPagingController.dispose();
    companiesPagingController.dispose();
  }
}

enum CatalogPage {
  products,
  companies,
}
