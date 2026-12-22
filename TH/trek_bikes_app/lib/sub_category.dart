class SubCategory {
  final int id;
  final int categoryid;
  final String name;
  final String title;
  final String description;
  final String imageUrl;
  SubCategory({
    required this.id,
    required this.categoryid,
    required this.name,
    required this.title,
    required this.description,
    required this.imageUrl,
  });
  factory SubCategory.fromMap(Map<String, dynamic> map) {
    return SubCategory(
      id: map['id'],
      categoryid: map['categoryId'],
      name: map['name'],
      title: map['title'],
      description: map['description'],
      imageUrl: map['imageUrl'],
    );
  }
}
