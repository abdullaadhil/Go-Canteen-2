import 'package:flutter/material.dart';
import 'package:canteengo_core/canteengo_core.dart';

class MenuManagementScreen extends StatefulWidget {
  const MenuManagementScreen({super.key});

  @override
  State<MenuManagementScreen> createState() => _MenuManagementScreenState();
}

class _MenuManagementScreenState extends State<MenuManagementScreen> {
  // Mock data matching the design reference
  final List<FoodItem> _mockFoods = [
    const FoodItem(id: '1', name: 'Veg Meals', description: 'Rice, Sambar, Poriyal, Curd', price: 90.0, imageUrl: '', category: 'Lunch', isVeg: true, prepTimeMinutes: 10, isAvailable: true),
    const FoodItem(id: '2', name: 'Chicken Biryani', description: 'Aromatic biryani with Chicken', price: 140.0, imageUrl: '', category: 'Lunch', isVeg: false, prepTimeMinutes: 15, isAvailable: false),
    const FoodItem(id: '3', name: 'Masala Dosa', description: 'Crispy Dosa with Sambar & Chutney', price: 50.0, imageUrl: '', category: 'Breakfast', isVeg: true, prepTimeMinutes: 5, isAvailable: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Management'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.primaryGreen,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          // Add new food item logic
        },
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _mockFoods.length,
        separatorBuilder: (context, index) => const Divider(height: 24),
        itemBuilder: (context, index) {
          final food = _mockFoods[index];
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Food Image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: 60,
                  height: 60,
                  color: Colors.grey.shade300,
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
                      '₹${food.price.toInt()} • ${food.category}',
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              // Toggle Availability
              Switch(
                value: food.isAvailable,
                activeColor: AppTheme.primaryGreen,
                onChanged: (val) {
                  setState(() {
                    _mockFoods[index] = food.copyWith(isAvailable: val);
                  });
                },
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.grey),
                onPressed: () {},
              ),
            ],
          );
        },
      ),
    );
  }
}
