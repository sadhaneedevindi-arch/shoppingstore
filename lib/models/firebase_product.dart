class FirebaseProduct {
  final String id;
  final String name;
  final String brand;
  final String category;
  final String subCategory;
  final double price;
  final double rating;
  final String image;
  final String description;
  final List<String> sizes;
  final List<String> colors;
  final int reviewCount;
  bool isWishlisted;

  FirebaseProduct({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.subCategory,
    required this.price,
    required this.rating,
    required this.image,
    required this.description,
    required this.sizes,
    required this.colors,
    required this.reviewCount,
    this.isWishlisted = false,
  });

  factory FirebaseProduct.fromMap(String id, Map<String, dynamic> data) {
    return FirebaseProduct(
      id:          id,
      name:        (data['name']        as String?) ?? 'Unknown',
      brand:       (data['brand']       as String?) ?? '',
      category:    (data['category']    as String?) ?? '',
      subCategory: (data['subCategory'] as String?) ?? 'All',
      price:       (data['price']       as num?)?.toDouble()  ?? 0.0,
      rating:      (data['rating']      as num?)?.toDouble()  ?? 0.0,
      image:       (data['image']       as String?) ?? '',
      description: (data['description'] as String?) ?? '',
      reviewCount: (data['reviewCount'] as num?)?.toInt()     ?? 0,
      sizes: data['sizes'] != null
          ? List<String>.from(data['sizes'] as List)
          : ['M'],
      colors: data['colors'] != null
          ? List<String>.from(data['colors'] as List)
          : ['#000000'],
    );
  }
}