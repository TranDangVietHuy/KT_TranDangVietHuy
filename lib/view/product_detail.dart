import 'package:flutter/material.dart';
import 'package:kt_trandangviethuy/viewModel/product_view_model.dart';

class ProductDetail extends StatelessWidget {
  final ProductViewModel pvm;
  final String? productName;

  const ProductDetail({
    super.key,
    required this.pvm,
    required this.productName,
  });

  @override
  Widget build(BuildContext context) {
    final selectedProduct = productName == null
        ? null
        : pvm.findProductByName(productName!);

    if (selectedProduct == null) {
      return const Center(
        child: Text(
          'Select a product to view detail',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              selectedProduct.image,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 220,
                  color: const Color(0xFFE5E5EA),
                  child: const Icon(Icons.image_not_supported_outlined),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  selectedProduct.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '-${selectedProduct.discountPercent.toStringAsFixed(0)}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (int i = 0; i < 5; i++)
                Icon(
                  i < selectedProduct.displayRating.round()
                      ? Icons.star
                      : Icons.star_border,
                  size: 18,
                  color: Colors.amber,
                ),
              const SizedBox(width: 6),
              Text(
                selectedProduct.displayRating.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF636366),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Text(
                ' ・ ',
                style: TextStyle(fontSize: 14, color: Color(0xFF8E8E93)),
              ),
              Text(
                '${selectedProduct.displayReviewCount} reviews',
                style: const TextStyle(fontSize: 14, color: Color(0xFF8E8E93)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '\$${selectedProduct.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '\$${selectedProduct.discountPrice.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            selectedProduct.description,
            style: const TextStyle(fontSize: 16, height: 1.4),
          ),
        ],
      ),
    );
  }
}
