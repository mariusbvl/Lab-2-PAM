import 'package:clothes_shop_lab2/data/products/sport_dress.dart';
import 'package:clothes_shop_lab2/data/products/sports_dress_2.dart';
import '../../models/product_section.dart';
import 'package:flutter/material.dart';
import '../products/striped_dress.dart';


final dressesSection = ProductSection(
  title: "Dresses",
  subtitle: "You've never seen it before!",
  labelText: "Dress",
  labelColor: Colors.white,
  isNew: false,
  products: [
    sportDress,
    sportDress2,
    stripedDress
  ],
);