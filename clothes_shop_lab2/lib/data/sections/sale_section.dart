import 'dart:ui';

import 'package:flutter/material.dart';

import '../../models/product_section.dart';
import '../products/evening_dress.dart';
import '../products/sport_dress.dart';
import '../products/sports_dress_2.dart';


final saleSection = ProductSection(
  title: "Sale",
  subtitle: "Super summer sale",
  labelText: "-20%",
  labelColor: Colors.red,
  products: [
    eveningDress,
    sportDress,
    sportDress2
  ],
);