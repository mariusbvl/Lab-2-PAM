// widgets/product_section_widget.dart
import 'package:flutter/material.dart';
import '../models/product_section.dart';
import '../widgets/product_cards.dart';

class ProductSectionWidget extends StatelessWidget {
  final ProductSection section;

  const ProductSectionWidget({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    section.title,
                    style: const TextStyle(
                      fontSize: 34,
                      fontFamily: "Metropolis",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    section.subtitle,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              const Text("View all", style: TextStyle(color: Colors.black)),
            ],
          ),
        ),

        // Horizontal List of Products
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: section.products.length,
            itemBuilder: (context, index) {
              final product = section.products[index];
              return section.isNew
                  ? ProductCards.buildNewProductCard(context, product)
                  : ProductCards.buildSaleProductCard(context, product);
            },
          ),
        ),
      ],
    );
  }
}
