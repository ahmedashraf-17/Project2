import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/product.dart';
import '../data/categories_data.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  String _filterPriority = 'All';
  String _filterCategory = 'All';
  String _searchQuery = '';

  List<Product> get products => _filteredProducts.isEmpty && _searchQuery.isEmpty
      ? _products
      : _filteredProducts;

  int get totalItems => _products.length;
  
  int get purchasedItems => _products.where((p) => p.isPurchased).length;
  
  double get totalSpent => _products
      .where((p) => p.isPurchased)
      .fold(0, (sum, p) => sum + p.totalPrice);
  
  double get progressValue => totalItems == 0 ? 0 : purchasedItems / totalItems;
  
  List<String> get allCategories {
    Set<String> categories = {};
    for (var product in _products) {
      categories.add(product.category);
    }
    return ['All', ...categories];
  }

  // تحميل البيانات
  Future<void> loadProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final String? productsString = prefs.getString('products');
    
    if (productsString != null) {
      List<dynamic> productsMap = json.decode(productsString);
      _products = productsMap.map((map) => Product.fromMap(map)).toList();
    } else {
      _products = [];
    }
    
    _applyFilters();
    notifyListeners();
  }

  // حفظ البيانات
  Future<void> _saveProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final productsString = json.encode(_products.map((p) => p.toMap()).toList());
    await prefs.setString('products', productsString);
  }

  // إضافة منتج
  Future<void> addProduct(Product product) async {
    if (product.category == 'Other') {
      product.category = CategoriesData.getCategory(product.name);
    }
    
    _products.add(product);
    await _saveProducts();
    _applyFilters();
    notifyListeners();
  }

  // تعديل منتج
  Future<void> updateProduct(Product product) async {
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
      await _saveProducts();
      _applyFilters();
      notifyListeners();
    }
  }

  // حذف منتج
  Future<void> deleteProduct(String id) async {
    _products.removeWhere((p) => p.id == id);
    await _saveProducts();
    _applyFilters();
    notifyListeners();
  }

  // تبديل حالة الشراء
  Future<void> togglePurchased(String id) async {
    final index = _products.indexWhere((p) => p.id == id);
    if (index != -1) {
      _products[index].isPurchased = !_products[index].isPurchased;
      if (_products[index].isPurchased && _products[index].recurringDays > 0) {
        _products[index].lastPurchased = DateTime.now();
      }
      await _saveProducts();
      _applyFilters();
      notifyListeners();
    }
  }

  // فلترة حسب الأولوية
  void filterByPriority(String priority) {
    _filterPriority = priority;
    _applyFilters();
    notifyListeners();
  }

  // فلترة حسب التصنيف
  void filterByCategory(String category) {
    _filterCategory = category;
    _applyFilters();
    notifyListeners();
  }

  // بحث
  void searchProducts(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  // تطبيق الفلترة
  void _applyFilters() {
    _filteredProducts = _products.where((product) {
      if (_filterPriority != 'All' && product.priority != _filterPriority) {
        return false;
      }
      if (_filterCategory != 'All' && product.category != _filterCategory) {
        return false;
      }
      if (_searchQuery.isNotEmpty && 
          !product.name.toLowerCase().contains(_searchQuery.toLowerCase())) {
        return false;
      }
      return true;
    }).toList();
  }

  // إعادة ترتيب المنتجات
  void reorderProducts(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final product = _products.removeAt(oldIndex);
    _products.insert(newIndex, product);
    _applyFilters();
    _saveProducts();
    notifyListeners();
  }

  // إضافة سريعة
  void quickAdd(String name) {
    final product = Product(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      quantity: 1,
      price: 0,
      createdAt: DateTime.now(),
      category: CategoriesData.getCategory(name),
    );
    addProduct(product);
  }

  // تصدير القائمة كنص
  String exportListAsText() {
    StringBuffer buffer = StringBuffer();
    buffer.writeln('قائمة التسوق - ${DateTime.now().toLocal()}');
    buffer.writeln('=' * 40);
    buffer.writeln('');
    
    for (var product in _products) {
      buffer.writeln('• ${product.name}');
      buffer.writeln('  الكمية: ${product.quantity}');
      buffer.writeln('  السعر: ${product.price.toStringAsFixed(2)} ج.م');
      buffer.writeln('  الإجمالي: ${product.totalPrice.toStringAsFixed(2)} ج.م');
      buffer.writeln('  الأولوية: ${_getPriorityText(product.priority)}');
      buffer.writeln('  التصنيف: ${CategoriesData.getCategoryName(product.category)}');
      buffer.writeln('  الحالة: ${product.isPurchased ? "✓ تم الشراء" : "○ لم يتم"}');
      buffer.writeln('');
    }
    
    buffer.writeln('=' * 40);
    buffer.writeln('إجمالي المشتريات: ${totalSpent.toStringAsFixed(2)} ج.م');
    buffer.writeln('تم شراء $purchasedItems من $totalItems منتج');
    
    return buffer.toString();
  }
  
  String _getPriorityText(String priority) {
    switch (priority) {
      case 'High': return 'مهم جداً';
      case 'Medium': return 'مهم';
      case 'Low': return 'عادي';
      default: return priority;
    }
  }
}