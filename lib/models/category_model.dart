class CategoryModel {
  final String title;
  final String banner;
  final List<CategoryItem> items;

  CategoryModel({
    required this.title,
    required this.banner,
    required this.items,
  });
}

class CategoryItem {
  final String name;
  final String image;

  CategoryItem({required this.name, required this.image});
}
