import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/similar_product_card.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          product.title,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main product image
            Image.asset(product.imagePath, fit: BoxFit.fitHeight, width: double.infinity, height: 413),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Size + Color dropdowns
                  // Size + Color dropdowns + Heart button
                  Row(
                    children: [
                      // Size dropdown
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          hint: const Text("Size"),
                          items: ["S", "M", "L", "XL"]
                              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                              .toList(),
                          onChanged: (val) {},
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Color dropdown
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          hint: const Text("Black"),
                          items: ["Black", "Red", "Blue"]
                              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                              .toList(),
                          onChanged: (val) {},
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Heart button
                      Container(
                        height: 52,
                        width: 52,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.favorite_border, color: Colors.black),
                          onPressed: () {
                            // TODO: add favorite logic
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),


                  // Brand, price, rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(product.brand,
                          style: const TextStyle(fontSize: 24,fontFamily: "Metropolis" ,fontWeight: FontWeight.w600)),
                      Text("${product.price}",
                          style: const TextStyle(
                              fontSize: 24,fontFamily: "Metropolis" ,fontWeight: FontWeight.w600, color: Colors.black)),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Row(
                        children: List.generate(
                            5,
                                (index) =>
                            const Icon(Icons.star, color: Colors.amber, size: 16)),
                      ),
                      const SizedBox(width: 6),
                      const Text("(10)", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Text(
                    product.description,
                    style: const TextStyle(fontSize: 14, color: Colors.black, height: 1.5),
                  ),
                  const SizedBox(height: 20),

                  // Add to Cart button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "ADD TO CART",
                        style: TextStyle(
                            color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Info sections
                  _infoTile("Shipping info"),
                  const Divider(),
                  _infoTile("Support"),
                  const SizedBox(height: 20),

                  // Similar products
                  const Text("You can also like this",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 220,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      children: [
                        SimilarProductCard.buildSimilarProduct(
                            "Evening Dress", "15\$", "12\$", "assets/dress1.png"),
                        SimilarProductCard.buildSimilarProduct(
                            "T-Shirt Sailing", "10\$", null, "assets/shirt1.png"),
                        SimilarProductCard.buildSimilarProduct(
                            "Mango Boy", "10\$", null, "assets/dress3.png"),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String title) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {},
    );
  }
}
