import 'package:flutter/material.dart';
import 'package:canteengo_core/canteengo_core.dart';
import 'package:go_router/go_router.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Mock cart items
  final List<Map<String, dynamic>> _cartItems = [
    {
      'food': const FoodItem(
        id: '1',
        name: 'Veg Meals',
        description: 'Rice, Sambar',
        price: 90.0,
        imageUrl: '',
        category: 'Lunch',
        prepTimeMinutes: 10,
      ),
      'quantity': 1,
    },
    {
      'food': const FoodItem(
        id: '2',
        name: 'Chicken Biryani',
        description: 'With chicken',
        price: 140.0,
        imageUrl: '',
        category: 'Lunch',
        prepTimeMinutes: 15,
      ),
      'quantity': 1,
    },
    {
      'food': const FoodItem(
        id: '3',
        name: 'Masala Dosa',
        description: 'Crispy Dosa',
        price: 50.0,
        imageUrl: '',
        category: 'Breakfast',
        prepTimeMinutes: 5,
      ),
      'quantity': 1,
    },
  ];

  @override
  Widget build(BuildContext context) {
    double itemTotal = _cartItems.fold(0, (sum, item) => sum + ((item['food'] as FoodItem).price * (item['quantity'] as int)));
    double packagingCharges = 10.0;
    double totalAmount = itemTotal + packagingCharges;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {},
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cart Items
                  ..._cartItems.map((item) {
                    final food = item['food'] as FoodItem;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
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
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(food.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                const SizedBox(height: 4),
                                Text('₹${food.price.toInt()}', style: const TextStyle(fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                          // Counter
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove, size: 16),
                                  onPressed: () {},
                                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                  padding: EdgeInsets.zero,
                                ),
                                Text('${item['quantity']}'),
                                IconButton(
                                  icon: const Icon(Icons.add, size: 16),
                                  onPressed: () {},
                                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                  padding: EdgeInsets.zero,
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    );
                  }),
                  
                  const Divider(height: 32),
                  
                  // Instructions
                  const Text('Instructions (Optional)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 8),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'No onions, Less spicy',
                      hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Bill Details
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Item Total', style: TextStyle(color: Colors.grey)),
                      Text('₹${itemTotal.toInt()}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Packaging Charges', style: TextStyle(color: Colors.grey)),
                      Text('₹${packagingCharges.toInt()}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: Divider(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('₹${totalAmount.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Checkout Button
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: PrimaryButton(
              text: 'Proceed to Pay',
              onPressed: () {
                context.push('/checkout');
              },
            ),
          ),
        ],
      ),
    );
  }
}
