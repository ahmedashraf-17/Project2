import 'package:flutter/material.dart';

class CategoriesData {
  static final Map<String, String> autoCategories = {
    'لبن': 'Dairy',
    'حليب': 'Dairy',
    'زبادي': 'Dairy',
    'جبنة': 'Dairy',
    'تفاح': 'Fruits',
    'موز': 'Fruits',
    'برتقال': 'Fruits',
    'طماطم': 'Vegetables',
    'خيار': 'Vegetables',
    'لحم': 'Meat',
    'فراخ': 'Meat',
    'سمك': 'Fish',
    'خبز': 'Bakery',
    'عيش': 'Bakery',
    'مياه': 'Beverages',
    'عصير': 'Beverages',
    'صابون': 'Cleaning',
  };

  static final Map<String, List<String>> smartSuggestions = {
    'لبن': ['زبادي', 'جبنة'],
    'خبز': ['جبنة', 'زيتون'],
    'شاي': ['سكر', 'نعناع'],
  };

  static String getCategory(String itemName) {
    for (var entry in autoCategories.entries) {
      if (itemName.toLowerCase().contains(entry.key.toLowerCase())) {
        return entry.value;
      }
    }
    return 'Other';
  }

  static List<String> getSuggestions(String itemName) {
    for (var entry in smartSuggestions.entries) {
      if (itemName.toLowerCase().contains(entry.key.toLowerCase())) {
        return entry.value;
      }
    }
    return [];
  }

  static Color getCategoryColor(String category) {
    switch (category) {
      case 'Dairy': return Colors.blue;
      case 'Fruits': return Colors.green;
      case 'Vegetables': return Colors.lightGreen;
      case 'Meat': return Colors.red;
      case 'Fish': return Colors.cyan;
      case 'Bakery': return Colors.orange;
      case 'Beverages': return Colors.teal;
      case 'Cleaning': return Colors.purple;
      default: return Colors.grey;
    }
  }

  static IconData getCategoryIcon(String category) {
    switch (category) {
      case 'Dairy': return Icons.egg;
      case 'Fruits': return Icons.apple;
      case 'Vegetables': return Icons.agriculture;
      case 'Meat': return Icons.restaurant;
      case 'Fish': return Icons.set_meal;
      case 'Bakery': return Icons.bakery_dining;
      case 'Beverages': return Icons.local_drink;
      case 'Cleaning': return Icons.cleaning_services;
      default: return Icons.shopping_bag;
    }
  }

  // أضف الدالة دي هنا 👇
  static String getCategoryName(String category) {
    switch (category) {
      case 'Dairy': return 'ألبان';
      case 'Fruits': return 'فواكه';
      case 'Vegetables': return 'خضروات';
      case 'Meat': return 'لحوم';
      case 'Fish': return 'أسماك';
      case 'Bakery': return 'مخبوزات';
      case 'Beverages': return 'مشروبات';
      case 'Cleaning': return 'تنظيف';
      default: return category;
    }
  }
}