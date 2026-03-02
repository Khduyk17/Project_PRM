import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../models/product_model.dart';
import 'package:provider/provider.dart';
import '../../controllers/product_provider.dart';
import '../home/widgets/product_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';
  String _selectedCategory = 'All';
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search products...',
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            filled: false,
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear, color: AppColors.textSecondary),
              onPressed: () {
                _searchController.clear();
                setState(() => _query = '');
              },
            ),
          ),
          onChanged: (val) {
            setState(() => _query = val);
          },
        ),
      ),
      body: Column(
        children: [
          _buildFilterRow(),
          Expanded(
            child: Consumer<ProductProvider>(
              builder: (context, provider, child) {
                // Ta mock search local trực tiếp từ data đã load cho nhanh và mượt
                final results = provider.products.where((p) {
                  final matchTitle = p.name.toLowerCase().contains(_query.toLowerCase());
                  final matchCat = _selectedCategory == 'All' || p.category == _selectedCategory;
                  return matchTitle && matchCat;
                }).toList();

                if (results.isEmpty) {
                  return const Center(
                    child: Text('No products found matching your search.'),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: results.length,
                  itemBuilder: (context, index) => ProductCard(product: results[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRow() {
    final categories = ['All', 'Shoes', 'Tech', 'Clothing', 'Accessories'];
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = _selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0, top: 8, bottom: 8),
            child: ChoiceChip(
              label: Text(cat),
              selected: isSelected,
              onSelected: (val) {
                if (val) setState(() => _selectedCategory = cat);
              },
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
