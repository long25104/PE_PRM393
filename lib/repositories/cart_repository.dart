// lib/repositories/cart_repository.dart

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/cart_item.dart';

class CartRepository {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'cart.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE Cart (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            product_id TEXT NOT NULL,
            name TEXT NOT NULL,
            original_price REAL NOT NULL,
            discount_price REAL NOT NULL,
            image_path TEXT NOT NULL,
            quantity INTEGER NOT NULL DEFAULT 1
          )
        ''');
        // Seed default products
        await db.insert('Cart', {
          'product_id': 'iphone15',
          'name': 'iPhone 15',
          'original_price': 1199.0,
          'discount_price': 999.0,
          'image_path': 'assets/images/iphone15.png',
          'quantity': 1,
        });
        await db.insert('Cart', {
          'product_id': 'samsung_s24',
          'name': 'Samsung S24',
          'original_price': 1099.0,
          'discount_price': 899.0,
          'image_path': 'assets/images/samsung_s24.png',
          'quantity': 1,
        });
      },
    );
  }

  Future<List<CartItem>> getCartItems() async {
    final db = await database;
    final maps = await db.query('Cart');
    return maps.map((m) => CartItem.fromMap(m)).toList();
  }

  Future<void> updateQuantity(int id, int quantity) async {
    final db = await database;
    await db.update(
      'Cart',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> deleteItem(int id) async {
    final db = await database;
    await db.delete('Cart', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> insertItem(CartItem item) async {
    final db = await database;
    await db.insert('Cart', item.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }
}