class CategoryDetails {
  int? companies;
  int? products;
  List<Subcategory>? list;

  CategoryDetails({
    this.companies,
    this.products,
    this.list,
  });

  CategoryDetails.fromJson(Map<String, dynamic> json) {
    companies = json['companies'];
    products = json['products'];
    if (json['list'] != null) {
      list = <Subcategory>[];
      json['list'].forEach((v) {
        list!.add(Subcategory.fromJson(v));
      });
    } else {
      list = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['companies'] = companies;
    data['products'] = products;
    if (list != null) {
      data['list'] = list!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subcategory {
  int? id;
  String? name;
  String? image;
  bool? isActive;
  int? seqNo;
  int? categoryId;
  int? pavilionId;

  Subcategory({
    this.id,
    this.name,
    this.image,
    this.isActive,
    this.seqNo,
    this.categoryId,
    this.pavilionId,
  });

  Subcategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    isActive = json['is_active'];
    seqNo = json['seq_no'];
    categoryId = json['category_id'];
    pavilionId = json['pavilion_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['is_active'] = isActive;
    data['seq_no'] = seqNo;
    data['category_id'] = categoryId;
    data['pavilion_id'] = pavilionId;
    return data;
  }
}
