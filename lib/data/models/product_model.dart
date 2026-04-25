class ProductModel {
  final String id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final int soldCount;
  final String image;
  final List<String> gallery;
  final List<String> colors;
  final List<String> tags;
  final String stockNote;
  final String shippingNote;
  final List<String> sizes;
  final String description;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.soldCount,
    required this.image,
    required this.gallery,
    required this.colors,
    required this.tags,
    required this.stockNote,
    required this.shippingNote,
    required this.sizes,
    required this.description,
  });
}
