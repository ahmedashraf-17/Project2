import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../data/categories_data.dart';

class QuickAddBar extends StatefulWidget {
  const QuickAddBar({super.key});

  @override
  State<QuickAddBar> createState() => _QuickAddBarState();
}

class _QuickAddBarState extends State<QuickAddBar> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: 'أضف منتج بسرعة...',
                prefixIcon: const Icon(Icons.add_circle_outline),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () => _quickAdd(),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).cardColor,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              onSubmitted: (_) => _quickAdd(),
            ),
          ),
          if (_controller.text.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: CategoriesData.getCategoryColor(
                  CategoriesData.getCategory(_controller.text),
                ).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    CategoriesData.getCategoryIcon(
                      CategoriesData.getCategory(_controller.text),
                    ),
                    size: 16,
                    color: CategoriesData.getCategoryColor(
                      CategoriesData.getCategory(_controller.text),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    CategoriesData.getCategoryName(
                      CategoriesData.getCategory(_controller.text),
                    ),
                    style: TextStyle(
                      fontSize: 12,
                      color: CategoriesData.getCategoryColor(
                        CategoriesData.getCategory(_controller.text),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _quickAdd() {
    if (_controller.text.trim().isEmpty) return;
    
    final provider = Provider.of<ProductProvider>(context, listen: false);
    final itemName = _controller.text.trim();
    provider.quickAdd(itemName);
    
    _controller.clear();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم إضافة $itemName بنجاح'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }
}