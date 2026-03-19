// lib/views/product_detail_view.dart

import 'package:flutter/material.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Product Detail',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1A1A2E),
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: const Center(
        child: Text(
          'Product Detail Screen',
          style: TextStyle(
            fontSize: 18,
            color: Color(0xFF1A1A2E),
          ),
        ),
      ),
    );
  }
}