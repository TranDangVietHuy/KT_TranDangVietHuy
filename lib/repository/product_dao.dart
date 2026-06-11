import 'package:kt_trandangviethuy/models/product.dart';

class ProductDao {
  final List<Product> products = [
    Product(
      id: 1,
      name: 'iPhone 15',
      description:
          'Apple smartphone with a 6.1-inch display, Dynamic Island, A16 Bionic chip, and 48MP main camera.',
      price: 1099,
      discountPercent: 9,
      image:
          'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/iphone-15-finish-select-202309-6-1inch-blue',
      rating: 4.8,
      reviewCount: 124,
    ),
    Product(
      id: 2,
      name: 'Samsung Galaxy S24',
      description:
          'Samsung flagship phone with Galaxy AI features, 6.2-inch AMOLED display, and a versatile triple camera system.',
      price: 999,
      discountPercent: 10,
      image:
          'https://images.samsung.com/is/image/samsung/p6pim/vn/sm-s921blbqxxv/gallery/vn-galaxy-s24-s921-sm-s921blbqxxv-thumb-539300549',
      rating: 4.7,
      reviewCount: 98,
    ),
    Product(
      id: 3,
      name: 'MacBook Air',
      description:
          'Thin and lightweight Apple laptop with an M-series chip, all-day battery life, and a Liquid Retina display.',
      price: 1299,
      discountPercent: 7,
      image:
          'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/mba13-midnight-select-202402',
      rating: 4.9,
      reviewCount: 156,
    ),
  ];

  ProductDao();

  List<Product> getAll() {
    return products;
  }

  Product? findProductByName(String name) {
    final index = products.indexWhere(
      (product) => product.name.toLowerCase() == name.toLowerCase(),
    );

    if (index < 0) return null;
    return products[index];
  }

  void addProduct(Product p) {
    var index = products.indexWhere((element) => element.id == p.id);
    if (index < 0) products.add(p);
  }

  void deleteProduct(int id) {
    products.removeWhere((element) => element.id == id);
  }

  void updateProduct(Product pNew) {
    var index = products.indexWhere((element) => element.id == pNew.id);
    var p = products[index];
    products.remove(p);
    products.add(pNew);
  }
}
