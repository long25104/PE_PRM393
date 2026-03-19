// lib/views/main_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/cart_viewmodel.dart';
import 'cart_view.dart';
import 'home_view.dart';
import 'product_detail_view.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _currentIndex = 2;

  final List<Widget> _screens = const [
    HomeView(),
    ProductDetailView(),
    CartView(),
  ];

  @override
  Widget build(BuildContext context) {
    // Tổng số lượng sản phẩm trong giỏ để hiển thị badge
    final totalItems = ref.watch(cartViewModelProvider
        .select((s) => s.items.fold<int>(0, (sum, i) => sum + i.quantity)));

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFF0071E3),
        unselectedItemColor: Colors.grey.shade400,
        backgroundColor: Colors.white,
        elevation: 12,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w400,
        ),
        items: [
          // Tab Home
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          // Tab Product Detail
          const BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view),
            label: 'Product Detail',
          ),
          // Tab Cart với badge
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: totalItems > 0,
              label: Text(
                '$totalItems',
                style:
                const TextStyle(fontSize: 10, color: Colors.white),
              ),
              backgroundColor: const Color(0xFF0071E3),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            activeIcon: Badge(
              isLabelVisible: totalItems > 0,
              label: Text(
                '$totalItems',
                style:
                const TextStyle(fontSize: 10, color: Colors.white),
              ),
              backgroundColor: const Color(0xFF0071E3),
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}