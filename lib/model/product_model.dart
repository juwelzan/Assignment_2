class ProductModel {
  final int batch;
  final int siit;
  final String? timer;
  final String imgLink;
  final String description;
  final String category;
  ProductModel({
    required this.batch,
    required this.siit,
    this.timer,
    required this.imgLink,
    required this.description,
    required this.category,
  });
}
