import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/model/shuffled_products_response.dart';
import 'package:kisan_lite/model/shuffled_companies_response.dart';
import 'package:kisan_lite/model/top_adds.dart';
import 'package:kisan_lite/providers/disposable_provider.dart';

import '../apis/apis.dart';
import '../helpers/logger.dart';
import '../model/product.dart';
import '../model/product_details_response.dart';

class ProductProvider extends DisposableProvider {
  final ApiService _api = ApiService();

  late int selectedCategoryId;

  var products = <Plist>[];

  var companies = <Clist>[];

  late int noOfProducts;
  late int noOfCompanies;

  List<Records> subCategoryProductsCompanyAdsList = [];

  int get totalProductPages {
    return noOfProducts > 0 ? (noOfProducts / 10).ceil() : 1;
  }

  int get totalCompanyPages {
    return noOfCompanies > 0 ? (noOfCompanies / 10).ceil() : 1;
  }

  int selectedPage = 0;

  /// For Shuffling the products
  int pIndex1 = 0;
  int pIndex2 = 0;
  int pMaxId = 0;

  /// For Shuffling the companies
  int cIndex1 = 0;
  int cIndex2 = 0;
  int cMaxId = 0;

  String? searchString;

  late PagingController<int, Plist> productsPagingController;
  late PagingController<int, Clist> companiesPagingController;

  void initPagingControllers() {
    productsPagingController = PagingController(firstPageKey: 1);
    companiesPagingController = PagingController(firstPageKey: 1);

    companiesPagingController.addPageRequestListener((pageKey) {
      logger.d('reqc: $pageKey');
      if (pageKey > 1) {
        loadMoreCompanies(pageKey);
      }
    });
    productsPagingController.addPageRequestListener((pageKey) {
      logger.d('reqp: $pageKey');
      if (pageKey > 1) {
        loadMoreProducts(pageKey);
      }
    });
  }

  void disposePagingControllers() {
    productsPagingController.dispose();
    companiesPagingController.dispose();
  }

  List<Product> allProducts = [];

  List<Product> favProducts = [];

  ProductDetails? selectedProduct;

  List<Plist> moreProductsFromSameCompany = [];
  List<Plist> similarProducts = [];

  Future<void> getAllProducts() async {
    final response = await _api.featuredProducts();
    allProducts.clear();
    for (final p in response['data']['list']) {
      allProducts.add(Product.fromJson(p));
    }
  }

  Future<void> getProductDetails(int productId) async {
    final responseMap = await _api.productDetails(productId);

    final obj = ProductDetailsResponse.fromJson(responseMap);

    selectedProduct = obj.data;

    moreProductsFromSameCompany.clear();
    moreProductsFromSameCompany = await getMoreProductsFromSameCompany();

    similarProducts.clear();
    similarProducts = await getSimilarProducts();
  }

  Future<bool> likeDislike(int userId) async {
    final response = await _api.likeDislikeProduct(
      userId,
      selectedProduct!.userId!,
      selectedProduct!.id!,
    );

    if (response['success'] == 'true') {
      return true;
    } else {
      return false;
    }
  }

  Future<void> getProductsAndCompaniesBySubCategory(int subCategoryId) async {
    selectedCategoryId = subCategoryId;
    _init();
    final prResponse = await _api.getProductsBySubCategory(
      selectedCategoryId,
      1,
      pIndex1,
      pIndex2,
      pMaxId,
    );

    final cResponse = await _api.getCompaniesBySubCategory(
      selectedCategoryId,
      1,
      cIndex1,
      cIndex2,
      cMaxId,
    );

    final ShuffeledProductsResponse pObj =
        ShuffeledProductsResponse.fromJson(prResponse);

    final ShuffledCompaniesResponse cObj =
        ShuffledCompaniesResponse.fromJson(cResponse);

    pIndex1 = pObj.data!.shuffledIndex1 ?? 0;
    pIndex2 = pObj.data!.shuffledIndex2 ?? 0;
    pMaxId = pObj.data!.maxId ?? 0;

    cIndex1 = cObj.data!.shuffledIndex1 ?? 0;
    cIndex2 = cObj.data!.shuffledIndex2 ?? 0;
    cMaxId = cObj.data!.maxId ?? 0;

    noOfProducts = pObj.data!.products!;
    noOfCompanies = cObj.data!.companies!;

    for (final i in pObj.data!.plist ?? []) {
      products.add(i);
    }

    for (final i in cObj.data!.clist ?? []) {
      companies.add(i);
    }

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

  Future<List<Records>> getAdsForCategoryDetails(int id) async {
    final response = await _api.getAdsForSubcategory(id);

    subCategoryProductsCompanyAdsList.clear();

    for (final ad in response) {
      final record = Records.fromJson(ad);

      subCategoryProductsCompanyAdsList.add(record);
    }

    return subCategoryProductsCompanyAdsList;
  }

  PageController pageController = PageController(initialPage: 0);

  void changePage(PCPage page) {
    if (page == PCPage.products) {
      selectedPage = 0;
    } else {
      selectedPage = 1;
    }

    pageController.animateToPage(
      selectedPage,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    notifyListeners();
  }

  void changePageIndex(PCPage page) {
    if (page == PCPage.products) {
      selectedPage = 0;
    } else {
      selectedPage = 1;
    }
    notifyListeners();
  }

  Future loadMoreProducts(int pageKey) async {
    Map<String, dynamic> pResponse;

    if (searchString != null) {
      pResponse = await _api.searchProducts(
        pageKey,
        searchString!,
      );
    } else {
      pResponse = await _api.getProductsBySubCategory(
        selectedCategoryId,
        pageKey,
        pIndex1,
        pIndex2,
        pMaxId,
      );
    }

    final ShuffeledProductsResponse pObj =
        ShuffeledProductsResponse.fromJson(pResponse);

    List<Plist> newPItems = [];

    if (pObj.data!.plist!.isNotEmpty) {
      newPItems = pObj.data!.plist!;

      for (final p in pObj.data!.plist!) {
        products.add(p);
      }

      if (totalProductPages == pageKey) {
        productsPagingController.appendLastPage(newPItems);
      } else {
        final newPageKey = pageKey + 1;
        productsPagingController.appendPage(
          newPItems,
          newPageKey,
        );
      }
    }
    notifyListeners();
  }

  Future loadMoreCompanies(
    int pageKey,
  ) async {
    Map<String, dynamic> cResponse;

    if (searchString != null) {
      cResponse = await _api.searchCompanies(
        pageKey,
        searchString!,
      );
    } else {
      cResponse = await _api.getCompaniesBySubCategory(
        selectedCategoryId,
        pageKey,
        pIndex1,
        pIndex2,
        pMaxId,
      );
    }

    final ShuffledCompaniesResponse cObj =
        ShuffledCompaniesResponse.fromJson(cResponse);

    List<Clist> newCItems = [];

    if (cObj.data!.clist!.isNotEmpty) {
      newCItems = cObj.data!.clist!;

      for (final c in cObj.data!.clist!) {
        companies.add(c);
      }

      if (totalCompanyPages == pageKey) {
        companiesPagingController.appendLastPage(newCItems);
      } else {
        final newPageKey = pageKey + 1;
        companiesPagingController.appendPage(
          newCItems,
          newPageKey,
        );
      }
    }

    notifyListeners();
  }

  bool isLastLoadCompanies(int pageNo) {
    if (noOfCompanies - (pageNo * 10) < 10) {
      return true;
    }

    return false;
  }

  void _init() {
    pIndex1 = 0;
    pIndex2 = 0;
    pMaxId = 0;

    cIndex1 = 0;
    cIndex2 = 0;
    cMaxId = 0;

    products.clear();
    companies.clear();

    noOfProducts = 0;
    noOfCompanies = 0;

    selectedPage = 0;

    initPagingControllers();
  }

  Future<List<Plist>> getMoreProductsFromSameCompany() async {
    final map = await _api.moreProductsFromSameCompany(
      selectedProduct!.userId!,
      selectedProduct!.id!,
    );

    final obj = ShuffeledProductsResponse.fromJson(map);

    if (obj.data!.plist != null) {
      return obj.data!.plist!;
    }
    return [];
  }

  Future<List<Plist>> getSimilarProducts() async {
    List<int> ids = selectedProduct!.productCategoryId != null
        ? [selectedProduct!.productCategoryId!]
        : [];

    final map = await _api.getSimilarProducts(
      ids,
      selectedProduct!.id!,
    );

    final obj = ShuffeledProductsResponse.fromJson(map);

    if (obj.data!.plist != null) {
      return obj.data!.plist!;
    }
    return [];
  }

  Future getProductsAndCompaniesBySearch(String srchString) async {
    _init();
    searchString = srchString;

    final prResponse = await _api.searchProducts(
      1,
      searchString!,
    );

    final cResponse = await _api.searchCompanies(
      1,
      searchString!,
    );

    final ShuffeledProductsResponse pObj =
        ShuffeledProductsResponse.fromJson(prResponse);

    final ShuffledCompaniesResponse cObj =
        ShuffledCompaniesResponse.fromJson(cResponse);

    pIndex1 = pObj.data!.shuffledIndex1 ?? 0;
    pIndex2 = pObj.data!.shuffledIndex2 ?? 0;
    pMaxId = pObj.data!.maxId ?? 0;

    cIndex1 = cObj.data!.shuffledIndex1 ?? 0;
    cIndex2 = cObj.data!.shuffledIndex2 ?? 0;
    cMaxId = cObj.data!.maxId ?? 0;

    noOfProducts = pObj.data!.products!;
    noOfCompanies = cObj.data!.companies!;

    for (final i in pObj.data!.plist ?? []) {
      products.add(i);
    }

    for (final i in cObj.data!.clist ?? []) {
      companies.add(i);
    }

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

  Future<void> productVisited({
    required int companyId,
    required productId,
    required int userId,
  }) async {
    await _api.productVisited(
      userId: userId,
      companyId: companyId,
      productId: productId,
    );
  }

  @override
  void disposeValues() {
    if (searchString == null) {
      return;
    }
    searchString = null;
  }
}

enum PCPage {
  products,
  companies,
}
