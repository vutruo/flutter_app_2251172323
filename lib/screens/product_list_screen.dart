import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/product_provider.dart';
import '../models/product_model.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _minPriceController = TextEditingController();
  final TextEditingController _maxPriceController = TextEditingController();
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      print('🔍 ProductListScreen initState - loading products...');
      context.read<ProductProvider>().loadProducts().then((_) {
        print('✅ Products loaded: ${context.read<ProductProvider>().products.length} products');
      }).catchError((e) {
        print('❌ Error loading products: $e');
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cửa Hàng - 2251172323'),
        elevation: 0,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, _) {
          if (productProvider.isLoading && productProvider.products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (productProvider.error != null) {
            return Center(
              child: Text('Lỗi: ${productProvider.error}'),
            );
          }

          return Column(
            children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: SearchBar(
                  onChanged: (value) {
                    _searchController.text = value;
                    productProvider.search(value);
                  },
                  leading: const Icon(Icons.search),
                  hintText: 'Tìm sản phẩm...',
                  trailing: [
                    IconButton(
                      icon: Icon(_showFilters
                          ? Icons.filter_alt
                          : Icons.filter_alt_outlined),
                      onPressed: () {
                        setState(() {
                          _showFilters = !_showFilters;
                        });
                      },
                    )
                  ],
                ),
              ),
              // Filter section
              if (_showFilters)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Danh mục',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: productProvider.categories
                              .map(
                                (category) => Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: FilterChip(
                                    label: Text(category),
                                    selected: productProvider
                                            .selectedCategory ==
                                        category,
                                    onSelected: (_) {
                                      productProvider.setCategory(category);
                                    },
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Khoảng Giá',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _minPriceController,
                              decoration: InputDecoration(
                                labelText: 'Từ',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              keyboardType: TextInputType.number,
                              onChanged: (value) {
                                if (value.isNotEmpty &&
                                    _maxPriceController.text.isNotEmpty) {
                                  try {
                                    double minPrice =
                                        double.parse(value);
                                    double maxPrice = double.parse(
                                        _maxPriceController.text);
                                    productProvider.setPriceRange(
                                      minPrice,
                                      maxPrice,
                                    );
                                  } catch (e) {}
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextField(
                              controller: _maxPriceController,
                              decoration: InputDecoration(
                                labelText: 'Đến',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              keyboardType: TextInputType.number,
                              onChanged: (value) {
                                if (value.isNotEmpty &&
                                    _minPriceController.text.isNotEmpty) {
                                  try {
                                    double minPrice = double.parse(
                                        _minPriceController.text);
                                    double maxPrice =
                                        double.parse(value);
                                    productProvider.setPriceRange(
                                      minPrice,
                                      maxPrice,
                                    );
                                  } catch (e) {}
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              // Products grid
              Expanded(
                child: productProvider.products.isEmpty
                    ? Center(
                        child: Text(
                          'Không tìm thấy sản phẩm',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: productProvider.products.length,
                        itemBuilder: (context, index) {
                          ProductModel product =
                              productProvider.products[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushNamed(
                                '/product-detail',
                                arguments: product,
                              );
                            },
                            child: Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Stack(
                                      children: [
                                        Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            borderRadius: const BorderRadius
                                                .vertical(
                                              top: Radius.circular(12),
                                            ),
                                            color: Colors.grey.shade200,
                                          ),
                                          child: product.imageUrl.isNotEmpty
                                              ? Image.network(
                                                  product.imageUrl,
                                                  fit: BoxFit.cover,
                                                  errorBuilder:
                                                      (context, error, stackTrace) {
                                                    return Container(
                                                      color: Colors.grey.shade300,
                                                      child: const Icon(
                                                        Icons.image_not_supported,
                                                      ),
                                                    );
                                                  },
                                                )
                                              : Container(
                                                  color: Colors.grey.shade300,
                                                  child: const Icon(
                                                    Icons.image_not_supported,
                                                  ),
                                                ),
                                        ),
                                        if (product.stock == 0)
                                          Positioned(
                                            top: 8,
                                            right: 8,
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.red,
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: const Text(
                                                'Hết hàng',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10,
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            const Icon(Icons.star,
                                                size: 14,
                                                color: Colors.amber),
                                            Text(
                                              '${product.rating} (${product.reviewCount})',
                                              style: const TextStyle(
                                                fontSize: 10,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          NumberFormat.currency(
                                            locale: 'vi_VN',
                                            symbol: '₫',
                                          ).format(product.price),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.blue,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
