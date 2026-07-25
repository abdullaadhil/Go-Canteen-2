import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:canteengo_core/canteengo_core.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final List<String> _categories = ['All', 'Breakfast', 'Lunch', 'Snacks', 'Beverages'];
  int _selectedCategoryIndex = 0;

  // Mock data matching the design reference
  final List<FoodItem> _mockFoods = [
    const FoodItem(
      id: '1',
      name: 'Veg Meals',
      description: 'Rice, Sambar, Poriyal, Curd',
      price: 90.0,
      imageUrl: 'https://via.placeholder.com/150', // Mock image
      category: 'Lunch',
      isVeg: true,
      prepTimeMinutes: 10,
    ),
    const FoodItem(
      id: '2',
      name: 'Chicken Biryani',
      description: 'Aromatic biryani with Chicken',
      price: 140.0,
      imageUrl: 'https://via.placeholder.com/150',
      category: 'Lunch',
      isVeg: false,
      prepTimeMinutes: 15,
    ),
    const FoodItem(
      id: '3',
      name: 'Masala Dosa',
      description: 'Crispy Dosa with Sambar & Chutney',
      price: 50.0,
      imageUrl: 'https://via.placeholder.com/150',
      category: 'Breakfast',
      isVeg: true,
      prepTimeMinutes: 5,
    ),
    const FoodItem(
      id: '4',
      name: 'Veg Sandwich',
      description: 'Grilled Sandwich with Veggies',
      price: 45.0,
      imageUrl: 'https://via.placeholder.com/150',
      category: 'Snacks',
      isVeg: true,
      prepTimeMinutes: 5,
    ),
    const FoodItem(
      id: '5',
      name: 'Tea',
      description: 'Hot Masala Tea',
      price: 15.0,
      imageUrl: 'https://via.placeholder.com/150',
      category: 'Beverages',
      isVeg: true,
      prepTimeMinutes: 2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final menuAsyncValue = ref.watch(menuStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {}, // Not needed in main layout, but kept for design accuracy
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => context.push('/cart'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Dropdown & Search section
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Main Canteen', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(width: 4),
                    const Icon(Icons.keyboard_arrow_down, size: 20),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for food...',
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  ),
                ),
              ],
            ),
          ),
          
          // Categories
          Container(
            height: 60,
            color: Colors.white,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final isSelected = _selectedCategoryIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(_categories[index]),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() => _selectedCategoryIndex = index);
                    },
                    selectedColor: AppTheme.primaryGreen,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    backgroundColor: Colors.grey.shade100,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    side: BorderSide.none,
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 8),

          // Food Items List
          Expanded(
            child: menuAsyncValue.when(
              loading: () => const Center(child: CircularProgressIndicator(color: AppTheme.primaryGreen)),
              error: (err, stack) => Center(child: Text('Error loading menu: $err')),
              data: (menuItems) {
                // For demo purposes, we will use mock data if Firestore is empty (before flutterfire setup)
                final foods = menuItems.isNotEmpty ? menuItems : _mockFoods;
                
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: foods.length,
                  separatorBuilder: (context, index) => const Divider(height: 24),
                  itemBuilder: (context, index) {
                    final food = foods[index];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Food Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 80,
                            height: 80,
                            color: Colors.grey.shade300,
                            // Mocking image with an icon
                            child: const Icon(Icons.fastfood, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                food.name,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                food.description,
                                style: const TextStyle(color: Colors.grey, fontSize: 12),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '₹${food.price.toInt()}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                        // Add Button
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryGreen,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              minimumSize: Size.zero,
                              elevation: 0,
                            ),
                            child: const Text('Add', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
