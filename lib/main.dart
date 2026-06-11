import 'package:flutter/material.dart';
import 'package:kt_trandangviethuy/view/product_detail.dart';
import 'package:kt_trandangviethuy/view/product_list.dart';
import 'package:kt_trandangviethuy/viewModel/product_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Product Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final ProductViewModel pvm = ProductViewModel();

  int selectedIndex = 0;
  String? selectedProductName;

  String get appBarTitle {
    if (selectedIndex == 1) return 'Product Detail';
    if (selectedIndex == 2) return 'Card Election';
    return 'Products';
  }

  void showProductDetail(String productName) {
    setState(() {
      selectedProductName = productName;
      selectedIndex = 1;
    });
  }

  void returnHome() {
    setState(() {
      selectedIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ProductList(
        pvm: pvm,
        onProductTap: (product) => showProductDetail(product.name),
      ),
      ProductDetail(pvm: pvm, productName: selectedProductName),
      const Center(
        child: Text(
          'Card Election',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        leading: selectedIndex == 1
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: returnHome,
              )
            : null,
        title: Text(appBarTitle, style: const TextStyle(color: Colors.white)),
      ),
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            activeIcon: Icon(Icons.description),
            label: 'Product Detail',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
