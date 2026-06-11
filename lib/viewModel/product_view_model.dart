import 'package:kt_trandangviethuy/models/product.dart';
import 'package:kt_trandangviethuy/repository/product_dao.dart';

class ProductViewModel {
  final ProductDao productDao = ProductDao();

  late final List<Product> products = productDao.getAll();

  List<Product> getAll() {
    return products;
  }

  Product? findProductByName(String name) {
    return productDao.findProductByName(name);
  }
}
