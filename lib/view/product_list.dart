import 'package:flutter/material.dart';
import 'package:kt_trandangviethuy/models/product.dart';
import 'package:kt_trandangviethuy/viewModel/product_view_model.dart';
import 'package:kt_trandangviethuy/widgets/card.dart';

class ProductList extends StatelessWidget {
  final ProductViewModel pvm;
  final ValueChanged<Product> onProductTap;

  const ProductList({super.key, required this.pvm, required this.onProductTap});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final orientation = MediaQuery.orientationOf(context);
    bool isPortrait = orientation == Orientation.portrait;

    final column = size.width < 500
        ? (isPortrait ? 1 : 2)
        : (isPortrait ? 2 : 3);
    final products = pvm.getAll();

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          color: Colors.white,
          child: TextField(
            style: const TextStyle(fontSize: 14, color: Colors.greenAccent),
            decoration: InputDecoration(
              hintText: 'Search products...',
              hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: const Icon(
                Icons.search_rounded,
                size: 18,
                color: Colors.grey,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.white, width: 0.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.white, width: 0.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.white, width: 1.5),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: GridView.count(
              crossAxisCount: column,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: size.width < 500 ? 2.4 : 2.1,
              children: [
                for (int i = 0; i < products.length; i++)
                  MovieCard(
                    product: products[i],
                    onTap: () => onProductTap(products[i]),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
