// models/product_section.dart
import 'package:flutter/material.dart';
import 'product.dart';

class ProductSection {
  final String title;
  final String subtitle;
  final List<Product> products;
  final Color labelColor;
  final String labelText;
  final bool isNew;

  const ProductSection({
    required this.title,
    required this.subtitle,
    required this.products,
    required this.labelText,
    required this.labelColor,
    this.isNew = false,
  });
}
