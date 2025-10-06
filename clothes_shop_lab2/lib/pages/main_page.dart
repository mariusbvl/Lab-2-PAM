// pages/main_page.dart
import 'package:clothes_shop_lab2/data/products/evening_dress.dart';
import 'package:clothes_shop_lab2/data/products/sport_dress.dart';
import 'package:clothes_shop_lab2/data/products/sports_dress_2.dart';
import 'package:clothes_shop_lab2/data/products/striped_dress.dart';
import 'package:clothes_shop_lab2/data/products/t-shirt.dart';
import 'package:clothes_shop_lab2/data/sections/Dresses.dart';
import 'package:clothes_shop_lab2/data/sections/new_section.dart';
import 'package:clothes_shop_lab2/data/sections/sale_section.dart';
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/product_section.dart';
import '../widgets/product_section_widget.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      saleSection,
      newSection,
      dressesSection
    ];

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildBanner(),
            ...sections.map((s) => ProductSectionWidget(section: s)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Stack(
      children: [
        Container(
          height: 220,
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/banner.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const Positioned(
          left: 16,
          bottom: 20,
          child: Text(
            "Street clothes",
            style: TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontFamily: "Metropolis",
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
