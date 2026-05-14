import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';
import '../data/categories_data.dart';
import '../screens/product_details_screen.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(product.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(15),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) {
        Provider.of<ProductProvider>(context, listen: false)
            .deleteProduct(product.id);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم حذف المنتج')),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailsScreen(product: product),
                ),
              );
            },
            borderRadius: BorderRadius.circular(15),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Checkbox(
                    value: product.isPurchased,
                    onChanged: (_) {
                      Provider.of<ProductProvider>(context, listen: false)
                          .togglePurchased(product.id);
                    },
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            decoration: product.isPurchased
                                ? TextDecoration.lineThrough
                                : null,
                            color: product.isPurchased
                                ? Colors.grey
                                : null,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: _getPriorityColor(product.priority),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                _getPriorityText(product.priority),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Row(
                              children: [
                                Icon(
                                  CategoriesData.getCategoryIcon(product.category),
                                  size: 14,
                                  color: CategoriesData.getCategoryColor(product.category),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  CategoriesData.getCategoryName(product.category),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: CategoriesData.getCategoryColor(product.category),
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Icon(Icons.production_quantity_limits,
                                size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Text('${product.quantity} ×'),
                            const SizedBox(width: 4),
                            Text('${product.price.toStringAsFixed(2)} ج.م'),
                            const SizedBox(width: 8),
                            Text(
                              '${product.totalPrice.toStringAsFixed(2)} ج.م',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.grey[400]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      case 'Low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getPriorityText(String priority) {
    switch (priority) {
      case 'High':
        return 'مهم جداً';
      case 'Medium':
        return 'مهم';
      case 'Low':
        return 'عادي';
      default:
        return priority;
    }
  }
}