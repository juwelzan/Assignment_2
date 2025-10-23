// ignore_for_file: unnecessary_overrides, unrelated_type_equality_checks

import 'package:assignment_2/controller/all_product/all_product.dart';
import 'package:assignment_2/model/product_model.dart';
import 'package:get/get.dart';

class Controller extends GetxController {
  RxList<ProductModel> allProduct = AllProduct().allProducs.obs;
  RxList<ProductModel> filterProduct = <ProductModel>[].obs;
  RxString categorys = "Web & App Development".obs;
  RxList<String> allCategoryName = <String>[].obs;
  RxInt indx = 0.obs;

  @override
  void onInit() {
    final allCategory = allProduct.map((categor) => categor.category).toList();

    allCategoryName.addAll(allCategory);
    initialCategory();
    super.onInit();
  }

  void categoryFilter({required String catego}) {
    final curentCategory = allProduct
        .where((category) => category.category == catego)
        .toList();
    filterProduct.value = curentCategory.obs;
  }

  void initialCategory() {
    final curentCategor = allProduct
        .where((category) => category.category == "Web & App Development")
        .toList();
    filterProduct.value = curentCategor.obs;
  }
}
