import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_bag,
                size: 80,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 30),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildDetailRow('اسم المنتج', product.name, Icons.shopping_bag),
                    const Divider(),
                    _buildDetailRow('الكمية', '${product.quantity}', Icons.production_quantity_limits),
                    const Divider(),
                    _buildDetailRow('السعر', '${product.price.toStringAsFixed(2)} ج.م', Icons.currency_pound),
                    const Divider(),
                    _buildDetailRow('الإجمالي', '${product.totalPrice.toStringAsFixed(2)} ج.م', Icons.calculate),
                    const Divider(),
                    _buildDetailRow('الأولوية', _getPriorityText(product.priority), Icons.flag),
                    const Divider(),
                    _buildDetailRow('التاريخ', '${product.createdAt.day}/${product.createdAt.month}/${product.createdAt.year}', Icons.calendar_today),
                    if (product.notes != null) ...[
                      const Divider(),
                      _buildDetailRow('ملاحظات', product.notes!, Icons.note),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: product.isPurchased 
                    ? Colors.green.withValues(alpha: 0.1) 
                    : Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    product.isPurchased ? Icons.check_circle : Icons.shopping_cart,
                    color: product.isPurchased ? Colors.green : Colors.orange,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    product.isPurchased ? 'تم الشراء ✓' : 'لم يتم الشراء بعد',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: product.isPurchased ? Colors.green : Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 24, color: Colors.grey[600]),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _getPriorityText(String priority) {
    switch (priority) {
      case 'High':
        return 'مهم جداً 🔴';
      case 'Medium':
        return 'مهم 🟠';
      case 'Low':
        return 'عادي 🟢';
      default:
        return priority;
    }
  }
}