import 'package:clothes_shop_lab2/data/products/jeans.dart';
import 'package:flutter/material.dart';
import '../../models/product_section.dart';
import '../products/striped_dress.dart';
import '../products/t-shirt.dart';

final newSection = ProductSection(
  title: "New",
  subtitle: "You've never seen it before!",
  labelText: "NEW",
  labelColor: Colors.black,
  isNew: true,
  products: [
    stripedDress,
    tShirt,
    jeans,
  ],
);