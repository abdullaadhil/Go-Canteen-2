import 'package:flutter/material.dart';
import 'package:canteengo_core/canteengo_core.dart';
import 'package:go_router/go_router.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedSlot = '12:00 PM - 12:10 PM';
  String _selectedPayment = 'UPI';

  final List<String> _slots = [
    '12:00 PM - 12:10 PM',
    '12:10 PM - 12:20 PM',
    '12:20 PM - 12:30 PM',
    '12:30 PM - 12:40 PM',
  ];

  final List<Map<String, dynamic>> _payments = [
    {'name': 'UPI', 'icon': Icons.payment},
    {'name': 'Google Pay', 'icon': Icons.g_mobiledata},
    {'name': 'PhonePe', 'icon': Icons.phone_android},
    {'name': 'Paytm', 'icon': Icons.account_balance_wallet},
    {'name': 'Card Payment', 'icon': Icons.credit_card},
    {'name': 'Cash on Pickup', 'icon': Icons.money},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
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
                  const Text('Select Pickup Slot', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  ..._slots.map((slot) {
                    final isSelected = _selectedSlot == slot;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedSlot = slot),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isSelected ? AppTheme.primaryGreen : Colors.white,
                          border: Border.all(color: isSelected ? AppTheme.primaryGreen : Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          slot,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 24),
                  const Text('Payment Method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  ..._payments.map((payment) {
                    final isSelected = _selectedPayment == payment['name'];
                    return RadioListTile<String>(
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(payment['name']),
                          Icon(payment['icon'], color: Colors.grey),
                        ],
                      ),
                      value: payment['name'],
                      groupValue: _selectedPayment,
                      onChanged: (value) => setState(() => _selectedPayment = value!),
                      activeColor: AppTheme.primaryGreen,
                      contentPadding: EdgeInsets.zero,
                    );
                  }),
                ],
              ),
            ),
          ),
          
          // Bottom Payment Bar
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5)),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total Payable', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    Text('₹290', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  ],
                ),
                SizedBox(
                  width: 150,
                  child: PrimaryButton(
                    text: 'Pay Now',
                    onPressed: () => context.go('/order_confirmed'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
