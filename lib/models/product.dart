class AppImages {
  
  static const String yellowDress1    = 'assets/images/dress_1.png';
  static const String yellowDress2   = 'assets/images/dress_2.png';
  static const String yellowDress3    = 'assets/images/dress_3.png';
  static const String yellowDress4    = 'assets/images/dress_4.png';
  static const String shirt1 = 'assets/images/shirt 1.png';
  static const String shoes1 = 'assets/images/shoes 1.png';
  static const String saree1      = 'assets/images/women 1.png';
  static const String jean      = 'assets/images/women 2.png';
  static const String skirt1      = 'assets/images/women 3.png';
  static const String bangle      = 'assets/images/women 4.png';
  static const String bag1      = 'assets/images/women 5.png';
  static const String overcoat      = 'assets/images/women 6.png';
  static const String saree2      = 'assets/images/women 7.png';
  static const String shirt2    = 'assets/images/women 8.png';

  static const String iconNewIn  = 'assets/images/NewIn.png';
  static const String iconMen    = 'assets/images/Men.png';
  static const String iconWomen  = 'assets/images/Women.png';
  static const String iconShoes  = 'assets/images/Shoes.png';
  static const String iconBags   = 'assets/images/Bags.png';

  static const String banner = 'assets/images/elegant-beige-pantsuit.jpg';
}

class Product {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double rating;
  final int reviewCount;
  final String imagePath; // local asset path
  final String category;
  final String subCategory;
  final String description;
  final List<String> sizes;
  final List<String> colorHex;
  bool isWishlisted;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.imagePath,
    required this.category,
    required this.subCategory,
    required this.description,
    required this.sizes,
    required this.colorHex,
    this.isWishlisted = false,
  });
}


class CartItem {
  final Product product;
  String selectedSize;
  String selectedColor;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    this.quantity = 1,
  });

  double get totalPrice => product.price * quantity;
}


final List<Product> sampleProducts = [
  Product(
    id: '1',
    name: 'Printed T-Shirt',
    brand: "Men's Collection",
    price: 3000,
    rating: 4.0,
    reviewCount: 89,
    imagePath: AppImages.shirt1,
    category: 'Men',
    subCategory: 'T-Shirts',
    description:
        'Classic short sleeve printed t-shirt. Made from premium cotton for all-day comfort.',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colorHex: ['#2E7D32', '#1B4B8A', '#000000'],
  ),
  Product(
    id: '2',
    name: 'Brown Sneakers',
    brand: "Women's Collection",
    price: 2200,
    rating: 4.0,
    reviewCount: 134,
    imagePath: AppImages.shoes1,
    category: 'Shoes',
    subCategory: 'Shoes',
    description:
        'Classic high-rise jeans crafted from stretch denim. Flattering silhouette with all-day comfort.',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colorHex: ['#1565C0', '#000000', '#607D8B'],
  ),
  Product(
    id: '3',
    name: 'Fishtail Satin Skirt',
    brand: "Women's Collection",
    price: 8500,
    rating: 4.5,
    reviewCount: 212,
    imagePath: AppImages.skirt1,
    category: 'Women',
    subCategory: 'Skirts',
    description:
        'Essential fishtail satin skirt made from soft cotton. A wardrobe staple that pairs with everything.',
    sizes: ['XS', 'S', 'M', 'L'],
    colorHex: ['#FFFFFF', '#000000', '#9E9E9E'],
  ),
  Product(
    id: '4',
    name: 'Gold Color Bangle',
    brand: "Women's Collection",
    price: 3500,
    rating: 4.0,
    reviewCount: 67,
    imagePath: AppImages.bangle,
    category: 'Women',
    subCategory: 'Dresses',
    description:
        'Statement gold color bangle that elevates any outfit. Features a structured silhouette and premium finish.',
    sizes: ['S', 'M', 'L', 'XL'],
    colorHex: ['#E07030', '#000000', '#1B4B8A'],
  ),
  Product(
    id: '5',
    name: 'Accessories Set',
    brand: "Lightweight Causal Handbag",
    price: 2200,
    rating: 3.5,
    reviewCount: 45,
    imagePath: AppImages.bag1,
    category: 'Bags',
    subCategory: 'Shoulder',
    description:
        'Chic accessories set. Perfect for work or weekend outings.',
    sizes: ['One Size'],
    colorHex: ['#795548', '#000000', '#D7CCC8'],
  ),
  
  Product(
    id: '7',
    name: 'High Neck Yellow Dress',
    brand: "Women's Collection",
    price: 8500,
    rating: 3.5,
    reviewCount: 124,
    imagePath: AppImages.yellowDress1,
    category: 'Women',
    subCategory: 'Dresses',
    description:
        'Elegant high neck cotton yellow dress. Light and airy fabric perfect for warm weather.',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colorHex: ['#FFD600', '#FF6F00', '#E53935', '#F48FB1'],
  ),
  Product(
    id: '8',
    name: 'Printed Batik Saree',
    brand: "Women's Collection",
    price: 11500,
    rating: 4.5,
    reviewCount: 98,
    imagePath: AppImages.saree2,
    category: 'Women',
    subCategory: 'Saree',
    description:
        'Beautiful printed batik saree with intricate patterns. Premium quality fabric with vibrant colors.',
    sizes: ['Free Size'],
    colorHex: ['#FF6F00', '#1B4B8A', '#2E7D32'],
  ),
  Product(
    id: '9',
    name: 'Short Sleeve T-Shirt',
    brand: "Women's Collection",
    price: 3500,
    rating: 4.0,
    reviewCount: 87,
    imagePath: AppImages.shirt2,
    category: 'Women',
    subCategory: 'T-Shirts',
    description:
        'Classic short sleeve t-shirt in a flattering cut. Made from premium cotton for all-day comfort.',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colorHex: ['#1565C0', '#FFFFFF', '#9C27B0'],
  ),
  Product(
    id: '10',
    name: 'Green wrapped Saree',
    brand: "Women's Collection",
    price: 15000,
    rating: 4.0,
    reviewCount: 89,
    imagePath: AppImages.saree1,
    category: 'Women',
    subCategory: 'Saree',
    description:
        'A beautiful green wrap dress perfect for any occasion. Made from premium fabric with a comfortable, flattering fit.',
    sizes: ['Free size'],
    colorHex: ['#2E7D32', '#1B4B8A', '#000000'],
  ),
  Product(
    id: '11',
    name: 'High-Rise Jeans',
    brand: "Women's Collection",
    price: 2200,
    rating: 4.0,
    reviewCount: 134,
    imagePath: AppImages.jean,
    category: 'Women',
    subCategory: 'Jeans',
    description:
        'Classic high-rise jeans crafted from stretch denim. Flattering silhouette with all-day comfort.',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colorHex: ['#1565C0', '#000000', '#607D8B'],
  ),
];
